#pragma once
#include <dlfcn.h>
#include <mach-o/dyld.h>
#include <mach-o/loader.h>
#include <mach-o/nlist.h>
#include <cstring>
#include <cstdint>
#include <mutex>
#include <cstdio>
#include "Vector3.h"
#include "Quaternion.h"

// Runtime IL2CPP API lookup. Used only for two Unity calls that are not in the
// static OB56 mapping: Physics.Linecast (wall check) and Transform.set_rotation
// (keep the camera still during Silent Aim). If the symbols are not found,
// the features fall back to the old behavior without crashing.
namespace OB56IC {

struct Api {
    void* (*domain_get)();
    const void* const* (*domain_get_assemblies)(const void*, size_t*);
    const void* (*assembly_get_image)(const void*);
    void* (*class_from_name)(const void*, const char*, const char*);
    void* (*class_get_method_from_name)(void*, const char*, int);
    void* (*thread_attach)(void*);
    void* (*resolve_icall)(const char*);
    bool ready;
};

// Find a symbol in the Mach-O nlist symbol table of a loaded image. This also
// finds local (not exported) symbols, which dlsym cannot see.
inline void* findSymbolInMachO(const mach_header_64* header, intptr_t slide, const char* wanted) {
    if (!header || header->magic != MH_MAGIC_64) return nullptr;
    const symtab_command* symtab = nullptr;
    const uint8_t* cmd = reinterpret_cast<const uint8_t*>(header + 1);
    const uint8_t* end = cmd + header->sizeofcmds;
    for (uint32_t i = 0; i < header->ncmds; ++i) {
        if (size_t(end - cmd) < sizeof(load_command)) break;
        const auto* lc = reinterpret_cast<const load_command*>(cmd);
        if (lc->cmdsize < sizeof(load_command) || lc->cmdsize > size_t(end - cmd)) break;
        if (lc->cmd == LC_SYMTAB && lc->cmdsize >= sizeof(symtab_command)) {
            symtab = reinterpret_cast<const symtab_command*>(cmd);
            break;
        }
        cmd += lc->cmdsize;
    }
    if (!symtab || !symtab->nsyms || !symtab->strsize || !symtab->symoff || !symtab->stroff) return nullptr;
    const auto* syms = reinterpret_cast<const nlist_64*>(reinterpret_cast<const uint8_t*>(slide) + symtab->symoff);
    const char* strtab = reinterpret_cast<const char*>(slide) + symtab->stroff;
    const size_t wantedLen = std::strlen(wanted);
    for (uint32_t i = 0; i < symtab->nsyms; ++i) {
        uint32_t strx = syms[i].n_un.n_strx;
        if (strx >= symtab->strsize) continue;
        const char* name = strtab + strx;
        if (std::strncmp(name, wanted, wantedLen + 1) != 0) continue;
        if (!syms[i].n_value) continue;
        return reinterpret_cast<void*>(static_cast<uintptr_t>(slide) + syms[i].n_value);
    }
    return nullptr;
}

inline void* resolveInLoadedImages(const char* name) {
    uint32_t count = _dyld_image_count();
    // First pass: prefer UnityFramework. Second pass: main executable.
    for (int pass = 0; pass < 2; ++pass) {
        for (uint32_t i = 0; i < count; ++i) {
            const char* path = _dyld_get_image_name(i);
            bool isUnity = path && std::strstr(path, "UnityFramework");
            if (pass == 0 && !isUnity) continue;
            if (pass == 1 && i != 0) continue;
            void* handle = path ? dlopen(path, RTLD_LAZY) : nullptr;
            if (handle) {
                void* p = dlsym(handle, name);
                if (p) return p;
            }
            const auto* header = reinterpret_cast<const mach_header_64*>(_dyld_get_image_header(i));
            void* p = findSymbolInMachO(header, _dyld_get_image_vmaddr_slide(i), name);
            if (p) return p;
        }
    }
    return nullptr;
}

inline Api& api() {
    static Api a = {};
    static std::once_flag once;
    std::call_once(once, []() {
        auto resolve = [](const char* name) -> void* {
            void* p = dlsym(RTLD_DEFAULT, name);
            if (p) return p;
            return resolveInLoadedImages(name);
        };
        a.domain_get = reinterpret_cast<decltype(a.domain_get)>(resolve("il2cpp_domain_get"));
        a.domain_get_assemblies = reinterpret_cast<decltype(a.domain_get_assemblies)>(resolve("il2cpp_domain_get_assemblies"));
        a.assembly_get_image = reinterpret_cast<decltype(a.assembly_get_image)>(resolve("il2cpp_assembly_get_image"));
        a.class_from_name = reinterpret_cast<decltype(a.class_from_name)>(resolve("il2cpp_class_from_name"));
        a.class_get_method_from_name = reinterpret_cast<decltype(a.class_get_method_from_name)>(resolve("il2cpp_class_get_method_from_name"));
        a.thread_attach = reinterpret_cast<decltype(a.thread_attach)>(resolve("il2cpp_thread_attach"));
        a.resolve_icall = reinterpret_cast<decltype(a.resolve_icall)>(resolve("il2cpp_resolve_icall"));
        a.ready = a.domain_get && a.domain_get_assemblies && a.assembly_get_image &&
                  a.class_from_name && a.class_get_method_from_name;
    });
    return a;
}

inline void attachThread() {
    Api& a = api();
    if (!a.ready || !a.thread_attach || !a.domain_get) return;
    a.thread_attach(a.domain_get());
}

inline void* findClass(const char* ns, const char* name) {
    Api& a = api();
    if (!a.ready) return nullptr;
    void* domain = a.domain_get();
    if (!domain) return nullptr;
    size_t count = 0;
    const void* const* assemblies = reinterpret_cast<const void* const*>(a.domain_get_assemblies(domain, &count));
    if (!assemblies) return nullptr;
    for (size_t i = 0; i < count; ++i) {
        if (!assemblies[i]) continue;
        const void* image = a.assembly_get_image(assemblies[i]);
        if (!image) continue;
        void* klass = a.class_from_name(image, ns, name);
        if (klass) return klass;
    }
    return nullptr;
}

inline void* resolveMethodArgs(const char* ns, const char* cls, const char* method, int args) {
    Api& a = api();
    if (!a.ready) return nullptr;
    void* klass = findClass(ns, cls);
    if (!klass) return nullptr;
    void* methodInfo = a.class_get_method_from_name(klass, method, args);
    if (!methodInfo) return nullptr;
    // Il2CppMethodInfo starts with the native method pointer.
    return *reinterpret_cast<void**>(methodInfo);
}

inline void* resolveMethod(const char* ns, const char* cls, const char* method, int args) {
    void* fn = resolveMethodArgs(ns, cls, method, args);
    if (fn) return fn;
    Api& a = api();
    if (a.resolve_icall) {
        char full[160];
        std::snprintf(full, sizeof(full), "%s.%s::%s", ns, cls, method);
        fn = a.resolve_icall(full);
        if (fn) return fn;
    }
    return nullptr;
}

inline void* cachedMethod(void*& slot, int& tries, const char* ns, const char* cls, const char* method, int args) {
    if (slot) return slot;
    if (tries > 0 && (tries % 120) != 0) {
        ++tries;
        return nullptr;
    }
    ++tries;
    attachThread();
    slot = resolveMethod(ns, cls, method, args);
    return slot;
}

inline void* linecastFunction() {
    static void* fn = nullptr;
    static int tries = 0;
    if (fn) return fn;
    if (tries > 0 && (tries % 120) != 0) {
        ++tries;
        return nullptr;
    }
    ++tries;
    attachThread();
    // Unity declares Linecast with optional parameters, so the metadata has 4
    // args: (Vector3 start, Vector3 end, int layerMask, QueryTriggerInteraction).
    // Older builds use 2 or 3 args, so try all.
    fn = resolveMethod("UnityEngine", "Physics", "Linecast", 4);
    if (!fn) fn = resolveMethod("UnityEngine", "Physics", "Linecast", 3);
    if (!fn) fn = resolveMethod("UnityEngine", "Physics", "Linecast", 2);
    return fn;
}

inline bool linecastAvailable() {
    return linecastFunction() != nullptr;
}

inline bool linecast(Vector3 start, Vector3 end) {
    void* fn = linecastFunction();
    if (!fn) return false;
    // DefaultRaycastLayers = all layers except IgnoreRaycast (2).
    const int layerMask = -5;
    // QueryTriggerInteraction.Ignore = 1
    const int triggerMode = 1;
    Api& a = api();
    static int mode = -1;
    if (mode < 0) {
        void* klass = a.ready ? findClass("UnityEngine", "Physics") : nullptr;
        if (klass && a.class_get_method_from_name(klass, "Linecast", 4)) mode = 4;
        else if (klass && a.class_get_method_from_name(klass, "Linecast", 3)) mode = 3;
        else mode = 2;
    }
    if (mode == 4) {
        using Fn4 = bool (*)(Vector3, Vector3, int, int, const void*);
        return reinterpret_cast<Fn4>(fn)(start, end, layerMask, triggerMode, nullptr);
    }
    if (mode == 3) {
        using Fn3 = bool (*)(Vector3, Vector3, int, const void*);
        return reinterpret_cast<Fn3>(fn)(start, end, layerMask, nullptr);
    }
    using Fn2 = bool (*)(Vector3, Vector3, const void*);
    return reinterpret_cast<Fn2>(fn)(start, end, nullptr);
}

inline void* setRotationFunction() {
    static void* fn = nullptr;
    static int tries = 0;
    return cachedMethod(fn, tries, "UnityEngine", "Transform", "set_rotation", 1);
}

inline bool setTransformRotation(void* transform, Quaternion rotation) {
    using Fn = void (*)(void*, Quaternion, const void*);
    Fn fn = reinterpret_cast<Fn>(setRotationFunction());
    if (!fn || !transform) return false;
    fn(transform, rotation, nullptr);
    return true;
}

inline bool apiAvailable() {
    return api().ready;
}

} // namespace OB56IC

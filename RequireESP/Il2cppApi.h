#pragma once
#include <dlfcn.h>
#include <mach-o/dyld.h>
#include <cstring>
#include <mutex>
#include "Vector3.h"
#include "Quaternion.h"

// Runtime IL2CPP API lookup. Used only for two Unity calls that are not in the
// static OB56 mapping: Physics.Linecast (wall check) and Transform.set_rotation
// (keep the camera still during Silent Aim). If the symbols are not exported,
// the features fall back to the old behavior without crashing.
namespace OB56IC {

struct Api {
    void* (*domain_get)();
    const void* (*domain_get_assemblies)(const void*, size_t*);
    const void* (*assembly_get_image)(const void*);
    void* (*class_from_name)(const void*, const char*, const char*);
    void* (*class_get_method_from_name)(void*, const char*, int);
    bool ready;
};

inline Api& api() {
    static Api a = {};
    static std::once_flag once;
    std::call_once(once, []() {
        static void* unityHandle = nullptr;
        auto resolve = [](const char* name) -> void* {
            void* p = dlsym(RTLD_DEFAULT, name);
            if (p) return p;
            if (!unityHandle) {
                uint32_t count = _dyld_image_count();
                for (uint32_t i = 0; i < count; ++i) {
                    const char* path = _dyld_get_image_name(i);
                    if (path && std::strstr(path, "UnityFramework")) {
                        unityHandle = dlopen(path, RTLD_LAZY);
                        if (unityHandle) break;
                    }
                }
                if (!unityHandle) unityHandle = dlopen(NULL, RTLD_LAZY);
            }
            return unityHandle ? dlsym(unityHandle, name) : nullptr;
        };
        a.domain_get = reinterpret_cast<decltype(a.domain_get)>(resolve("il2cpp_domain_get"));
        a.domain_get_assemblies = reinterpret_cast<decltype(a.domain_get_assemblies)>(resolve("il2cpp_domain_get_assemblies"));
        a.assembly_get_image = reinterpret_cast<decltype(a.assembly_get_image)>(resolve("il2cpp_assembly_get_image"));
        a.class_from_name = reinterpret_cast<decltype(a.class_from_name)>(resolve("il2cpp_class_from_name"));
        a.class_get_method_from_name = reinterpret_cast<decltype(a.class_get_method_from_name)>(resolve("il2cpp_class_get_method_from_name"));
        a.ready = a.domain_get && a.domain_get_assemblies && a.assembly_get_image && a.class_from_name && a.class_get_method_from_name;
    });
    return a;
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

inline void* resolveMethod(const char* ns, const char* cls, const char* method, int args) {
    Api& a = api();
    if (!a.ready) return nullptr;
    void* klass = findClass(ns, cls);
    if (!klass) return nullptr;
    void* methodInfo = a.class_get_method_from_name(klass, method, args);
    if (!methodInfo) return nullptr;
    // Il2CppMethodInfo starts with the native method pointer.
    return *reinterpret_cast<void**>(methodInfo);
}

inline void* cachedMethod(void*& slot, int& tries, const char* ns, const char* cls, const char* method, int args) {
    if (slot) return slot;
    if (tries > 0 && (tries % 120) != 0) {
        ++tries;
        return nullptr;
    }
    ++tries;
    slot = resolveMethod(ns, cls, method, args);
    return slot;
}

inline void* linecastFunction() {
    static void* fn = nullptr;
    static int tries = 0;
    return cachedMethod(fn, tries, "UnityEngine", "Physics", "Linecast", 2);
}

inline bool linecastAvailable() {
    return linecastFunction() != nullptr;
}

inline bool linecast(Vector3 start, Vector3 end) {
    using Fn = bool (*)(Vector3, Vector3, const void*);
    Fn fn = reinterpret_cast<Fn>(linecastFunction());
    if (!fn) return false;
    return fn(start, end, nullptr);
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

} // namespace OB56IC

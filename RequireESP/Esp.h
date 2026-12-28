#ifndef ESP_H
#define ESP_H

#define RAD2DEG(x) ((float)(x) * (float)(180.f / IM_PI))
#define DEG2RAD(x) ((float)(x) * (float)(IM_PI / 180.f))
#include <unordered_map>
#include <cstdlib>

#include "./load/globals.h"
#include "Offsets.hpp"
#include "ManagedCall.h"
#include "PlayerDictionary.h"
#include "Il2cppApi.h"

ImU32 color = IM_COL32(255, 255, 255, 150);

static inline ImVec2 operator*(const ImVec2& lhs, const float rhs) { return ImVec2(lhs.x * rhs, lhs.y * rhs); }
static inline ImVec2 operator/(const ImVec2& lhs, const float rhs) { return ImVec2(lhs.x / rhs, lhs.y / rhs); }
static inline ImVec2 operator+(const ImVec2& lhs, const float rhs) { return ImVec2(lhs.x + rhs, lhs.y + rhs); }
static inline ImVec2 operator+(const ImVec2& lhs, const ImVec2& rhs) { return ImVec2(lhs.x + rhs.x, lhs.y + rhs.y); }
static inline ImVec2 operator-(const ImVec2& lhs, const ImVec2& rhs) { return ImVec2(lhs.x - rhs.x, lhs.y - rhs.y); }
static inline ImVec2 operator-(const ImVec2& lhs, const float rhs) { return ImVec2(lhs.x - rhs, lhs.y - rhs); }
static inline ImVec2 operator*(const ImVec2& lhs, const ImVec2& rhs) { return ImVec2(lhs.x * rhs.x, lhs.y * rhs.y); }
static inline ImVec2 operator/(const ImVec2& lhs, const ImVec2& rhs) { return ImVec2(lhs.x / rhs.x, lhs.y / rhs.y); }
static inline ImVec2& operator*=(ImVec2& lhs, const float rhs) {
    lhs.x *= rhs;
    lhs.y *= rhs;
    return lhs;
}
static inline ImVec2& operator/=(ImVec2& lhs, const float rhs) {
    lhs.x /= rhs;
    lhs.y /= rhs;
    return lhs;
}
static inline ImVec2& operator+=(ImVec2& lhs, const ImVec2& rhs) {
    lhs.x += rhs.x;
    lhs.y += rhs.y;
    return lhs;
}
static inline ImVec2& operator-=(ImVec2& lhs, const ImVec2& rhs) {
    lhs.x -= rhs.x;
    lhs.y -= rhs.y;
    return lhs;
}
static inline ImVec2& operator*=(ImVec2& lhs, const ImVec2& rhs) {
    lhs.x *= rhs.x;
    lhs.y *= rhs.y;
    return lhs;
}
static inline ImVec2& operator/=(ImVec2& lhs, const ImVec2& rhs) {
    lhs.x /= rhs.x;
    lhs.y /= rhs.y;
    return lhs;
}
static inline ImVec4 operator+(const ImVec4& lhs, const ImVec4& rhs) { return ImVec4(lhs.x + rhs.x, lhs.y + rhs.y, lhs.z + rhs.z, lhs.w + rhs.w); }
static inline ImVec4 operator-(const ImVec4& lhs, const ImVec4& rhs) { return ImVec4(lhs.x - rhs.x, lhs.y - rhs.y, lhs.z - rhs.z, lhs.w - rhs.w); }
static inline ImVec4 operator*(const ImVec4& lhs, const ImVec4& rhs) { return ImVec4(lhs.x * rhs.x, lhs.y * rhs.y, lhs.z * rhs.z, lhs.w * rhs.w); }

template <typename T>
inline T clamp(const T& n, const T& lower, const T& upper) {
    return std::max(lower, std::min(n, upper));
}


inline float lerp(float a, float b, float f) { return ::clamp<float>(a + f * (b - a), a > b ? b : a, a > b ? a : b); }

inline ImColor collerp(ImColor a, ImColor b, float f) { return {a.Value.x + f * (b.Value.x - a.Value.x), a.Value.y + f * (b.Value.y - a.Value.y), a.Value.z + f * (b.Value.z - a.Value.z), a.Value.w + f * (b.Value.w - a.Value.w)}; }

bool ESPEnable = false, ESPLine = false, ESPBox = false, ESP2DBox = false, ESP3DBox = false, ESP3DBox2 = false, Fov = false;
bool ESPDynamicBox = false;
bool ESPCount = false, ESPArrow = false, ESPArrow2 = false, ESPHealth = false, ESPHealth2 = false, ESPName = false;
bool ESPOutline = false, ESPDistance = false, ESPDistance2 = false, RS = false;

// Formato da box (0 = arredondada, 1 = retangular, 2 = com cantos)
extern int ESPBoxShape;

// Posição da barra de vida (0 = esquerda, 1 = direita)
extern int ESPHealthPosition;

// Sombra no nome (0 = com sombra)
extern int ESPNameShadow;

// Fonte usada para ESPName
extern ImFont* _espFont;

float sliderDistanceValue = 300.0f;
float AimbotFOV = 90.0f;
int AimCheck = 0;
int AimType = 0;
int AimWhen = 1;
bool Aimbot = false;
float AimDis = 150.0f;
bool Enable = true;
bool isAiming = false;
bool IgnoreBots = false;   // Pode ser ligado/desligado pelo menu
int AimMode = 1;           // 0 = Mais próximo do jogador | 1 = Mais próximo do centro da mira
bool IgnoreKnocked = false; // Ignora inimigos derrubados (knocked)
bool OnlyVisibleEnemies = false;
int AimTarget = 0;
bool ESPSkeleton = false;
bool SilentAim = false;
bool LimitToFOV = false;
bool enableESP = false;
float AimSpeed = 1.0f; // Valor entre 0.0f e 1.0f — 1.0 mira instantaneamente, 0.1 é bem lento
float colorVisible[4]   = { 0.8f, 0.498f, 1.0f, 1.0f };  // Roxo claro
float colorInvisible[4] = { 0.8f, 0.498f, 1.0f, 1.0f };  // Mesmo roxo claro

// Per-element ESP colors (RGBA 0..1), editable from the menu color squares
float espBoxColor[4]      = { 0.0f, 1.0f, 0.0f, 1.0f };  // green (reference)
float espLineColor[4]     = { 1.0f, 1.0f, 1.0f, 1.0f };  // white
float espHealthColor[4]   = { 0.0f, 1.0f, 0.15f, 1.0f }; // green at full HP, lerps to red when low
float espNameColor[4]     = { 1.0f, 1.0f, 1.0f, 1.0f };  // white
float espDistanceColor[4] = { 1.0f, 1.0f, 1.0f, 1.0f };  // white
float espSkeletonColor[4] = { 1.0f, 1.0f, 1.0f, 1.0f };  // white
float espCountColor[4]    = { 1.0f, 0.12f, 0.12f, 1.0f }; // enemies counter color
float espCountSize        = 20.0f;                          // enemies counter font size
float fovColor[4]         = { 0.12f, 0.52f, 0.97f, 0.9f };  // FOV circle color
float accentColor[4]      = { 0.12f, 0.52f, 0.97f, 1.0f };  // menu accent color
float AimProb             = 100.0f;                         // aim hit probability (1..100)

static inline ImColor EspColor(const float c[4]) { return ImColor(c[0], c[1], c[2], c[3]); }

void* get_main() {
    return OB56::call<void*>(Offsets::get_main);
}

void* get_transform(void* obj) {
    return obj ? OB56::call<void*>(Offsets::get_transform,obj) : nullptr;
}

void* get_transformNode(void* obj) {
    return obj ? OB56::call<void*>(Offsets::get_transformNode,obj) : nullptr;
}

Vector3 WorldToViewpoint(void* cam, Vector3 pos, int eye) {
    (void)eye;
    return cam ? OB56::call<Vector3>(Offsets::WorldToViewpoint,cam,pos) : Vector3();
}

Vector3 get_position(void* obj) {
    return obj ? OB56::call<Vector3>(Offsets::get_position,obj) : Vector3();
}

bool IsTeammate(void* player) {
    return player && OB56::call<bool>(Offsets::Team,player,false);
}

bool IsLocalPlayer(void* player) {
    return player && OB56::call<bool>(Offsets::Local,player);
}

ImVec2 world2screen_i(Vector3 pos) {
    auto cam = get_main();
    if (!cam) return {0, 0};

    Vector3 worldPoint = WorldToViewpoint(cam, pos, 2);
    Vector3 location;

    CGFloat screenWidth = [UIScreen mainScreen].bounds.size.width;
    CGFloat screenHeight = [UIScreen mainScreen].bounds.size.height;

    location.x = screenWidth * worldPoint.x;
    location.y = screenHeight - (screenHeight * worldPoint.y);
    location.z = worldPoint.z;

    return {location.x, location.y};
}

ImVec2 world2screen_c(Vector3 pos, bool& checker) {
    auto cam = get_main();
    if (!cam) return {0, 0};

    Vector3 worldPoint = WorldToViewpoint(cam, pos, 2);
    Vector3 location;

    CGFloat screenWidth = [UIScreen mainScreen].bounds.size.width;
    CGFloat screenHeight = [UIScreen mainScreen].bounds.size.height;

    location.x = screenWidth * worldPoint.x;
    location.y = screenHeight - (screenHeight * worldPoint.y);
    location.z = worldPoint.z;

    checker = location.z > 1;
    return {location.x, location.y};
}

int get_HP(void* player) {
    return player ? OB56::call<int>(Offsets::get_HP,player) : 0;
}

int get_maxHP(void* player) {
    return player ? OB56::call<int>(Offsets::get_maxHP,player) : 0;
}

bool get_isLiving(void* player) {
    if (get_HP(player) > 0) {
        return true;
    } else {
        return false;
    }
}

monoString* get_Nickname(void* player) {
    return player ? OB56::call<monoString*>(Offsets::Nickname,player) : nullptr;
}

std::string monoStringToStdString(monoString* mStr) {
    if (mStr == nullptr) return "";
    const char* s=mStr->toCString();
    return s ? std::string(s) : std::string();
}

std::string getPlayerNickname(void* player) {
    if (player == nullptr) return "";
    monoString* mStr = get_Nickname(player);
    return monoStringToStdString(mStr);
}

bool get_IsDieing(void* player) {
    return player && OB56::call<bool>(Offsets::get_IsDieing,player);
}

bool get_IsVisible(void* player) {
    return player && OB56::call<bool>(Offsets::get_IsVisible,player);
}

void* GetLocalPlayer(void* game) {
    (void)game;
    return OB56::call<void*>(Offsets::GetLocalPlayer);
}

void* Curent_Match() {
    return OB56::call<void*>(Offsets::CurrentMatch);
}

void* Camera_main() {
    return get_main();
}

Quaternion GetRotation(void* transform) {
    return transform ? OB56::call<Quaternion>(Offsets::GetRotation,transform) : Quaternion();
}

bool get_isLocalTeam(void* player) {
    return IsTeammate(player);
}

bool get_IsSighting(void* player) {
    return player && OB56::call<bool>(Offsets::get_IsSighting,player);
}

bool get_IsFiring(void* player) {
    return player && OB56::call<bool>(Offsets::get_IsFiring,player);
}

Vector3 WorldToScreenPoint(void* worldCam, Vector3 worldPos) {
    return worldCam ? OB56::call<Vector3>(Offsets::WorldToScreenPoint,worldCam,worldPos) : Vector3();
}

void* GetHeadPositions(void* player) {
    return player ? OB56::call<void*>(Offsets::GetHeadPositions,player) : nullptr;
}

void* Component_GetTransform(void* component) {
    return get_transform(component);
}

Quaternion GetRotationToTheLocation(Vector3 Target, float Height, Vector3 MyEnemy)
{
    return Quaternion::LookRotation((Target + Vector3(0, Height, 0)) - MyEnemy, Vector3(0, 1, 0));
}

static Vector3 GetHeadPosition(void* player) {
    return get_position(GetHeadPositions(player));
}

Vector3 GetNeckPosition(void* player) {
    Vector3 head = GetHeadPosition(player);
    Vector3 foot = get_position(Component_GetTransform(player));

    if (foot == Vector3(0, 0, 0)) {
        foot = Vector3(head.x, head.y - 1.0f, head.z);
    }

    float proportion = 0.9f; // Pescoço
    return head + (foot - head) * proportion;
}

Vector3 GetChestPosition(void* player) {
    Vector3 head = GetHeadPosition(player);
    Vector3 foot = get_position(Component_GetTransform(player));

    if (foot == Vector3(0, 0, 0)) {
        foot = Vector3(head.x, head.y - 1.0f, head.z);
    }

    float proportion = 0.75f; // Peito
    return head + (foot - head) * proportion;
}

Vector3 GetHipPosition(void* player) {
    return get_position(player ? OB56::call<void*>(Offsets::HipTF,player) : nullptr);
}

Vector3 GetLeftShoulderPosition(void* player) {
    return get_position(player ? OB56::call<void*>(Offsets::LeftShoulderTF,player) : nullptr);
}

Vector3 GetRightShoulderPosition(void* player) {
    return get_position(player ? OB56::call<void*>(Offsets::RightShoulderTF,player) : nullptr);
}

Vector3 GetLeftAnklePosition(void* player) {
    return get_position(player ? OB56::call<void*>(Offsets::LeftAnkleTF,player) : nullptr);
}

Vector3 GetRightAnklePosition(void* player) {
    return get_position(player ? OB56::call<void*>(Offsets::RightAnkleTF,player) : nullptr);
}

Vector3 GetLeftToePosition(void* player) {
    return get_position(player ? OB56::call<void*>(Offsets::LeftToeTF,player) : nullptr);
}

Vector3 GetRightToePosition(void* player) {
    return get_position(player ? OB56::call<void*>(Offsets::RightToeTF,player) : nullptr);
}

Vector3 GetLeftHandPosition(void* player) {
    return get_position(player ? OB56::call<void*>(Offsets::LeftHandTF,player) : nullptr);
}

Vector3 GetRightHandPosition(void* player) {
    return get_position(player ? OB56::call<void*>(Offsets::RightHandTF,player) : nullptr);
}

Vector3 GetRightForeArmPosition(void* player) {
    return get_position(player ? OB56::call<void*>(Offsets::RightForeArmTF,player) : nullptr);
}

Vector3 GetLeftForeArmPosition(void* player) {
    return get_position(player ? OB56::call<void*>(Offsets::LeftForeArmTF,player) : nullptr);
}

static Vector3 CameraMain(void* player) {
    if (!player) return Vector3();
    void* tf = *reinterpret_cast<void**>(reinterpret_cast<uintptr_t>(player)+Offsets::CameraMain);
    return get_position(tf);
}

Vector3 getPosition(void *transform) {
    return get_position(Component_GetTransform(transform));
}   

static Vector3 GetForward(void* transform) {
    return transform ? OB56::call<Vector3>(Offsets::GetForward,transform) : Vector3();
}

bool isFov(Vector3 vec1, Vector3 vec2, float diameter) {
    int x = vec1.x;
    int y = vec1.y;

    int x0 = vec2.x;
    int y0 = vec2.y;

    float radius = diameter / 2.0f; // Tính toán bán kính từ đường kính

    if ((pow(x - x0, 2) + pow(y - y0, 2)) <= pow(radius, 2)) {
        return true;
    } else {
        return false;
    }
}

Vector3 GetPlayerLocation(void* player) {
    Vector3 location;
    location = get_position(get_transform(player));
    return location;
}

bool IsClientBot(void* player) {
    return player && *reinterpret_cast<const bool*>(reinterpret_cast<uintptr_t>(player)+Offsets::IsClientBot);
}

bool IsAvatar(void* player) {
    return player && OB56::call<bool>(Offsets::IsAvatarReady,player);
}

bool ShouldIgnoreEnemy(void* enemy) {
    if (!enemy) return true;
    if (IgnoreBots && IsClientBot(enemy)) return true;
    if (IgnoreKnocked && get_IsDieing(enemy)) return true;
    if (get_HP(enemy) <= 0) return true;
    return false;
}

std::vector<void*> players;
void clearPlayers() {
    std::vector<void*> validPlayers;

    for (auto player : players) {
        if (!player) continue;
        if (!get_isLiving(player)) continue;
        if (get_HP(player) <= 0) continue;
        if (ShouldIgnoreEnemy(player)) continue;

        validPlayers.push_back(player);
    }

    players = validPlayers;
}


bool playerFind(void* pl) {
    if (pl != NULL) {
        for (int i = 0; i < players.size(); i++) {
            if (pl == players[i]) return true;
        }
    }
    return false;
}

static void* Player_GetHeadCollider(void* player) {
    return player ? OB56::call<void*>(Offsets::Player_GetHeadCollider,player) : nullptr;
}

static Vector3 Transform_GetPosition(void* transform) {
    return get_position(transform);
}

static void* GetTransform(void* player) {
    return get_transform(player);
}





bool IsVisible(void* player) {
    return get_IsVisible(player);
}

// Single ray test. The ray starts after the origin collider and stops well
// before the target, so neither the shooter nor the target counts as cover.
static bool EspLosClear(Vector3 origin, Vector3 target) {
    Vector3 delta = target - origin;
    float len = delta.magnitude();
    if (len < 0.05f) return true;
    Vector3 dir = delta / len;
    Vector3 start = origin + dir * 0.45f;
    Vector3 end = target - dir * 0.7f;
    if (Vector3::Distance(start, end) <= 0.05f) return true;
    return !OB56IC::linecast(start, end);
}

// Wall check with Physics.Linecast. First try from the camera (what the player
// sees), then from the player head (third person fallback).
static bool HasLineOfSightTo(Vector3 target, void* localPlayer) {
    if (!OB56IC::linecastAvailable()) return true;
    void* cam = get_main();
    if (cam) {
        Vector3 camPos = get_position(cam);
        if (!(camPos == Vector3(0, 0, 0)) && EspLosClear(camPos, target)) return true;
    }
    Vector3 origin = localPlayer ? GetHeadPosition(localPlayer) : Vector3();
    if (origin == Vector3(0, 0, 0)) origin = CameraMain(localPlayer);
    if (origin == Vector3(0, 0, 0)) return true;
    return EspLosClear(origin, target);
}

// Stricter visibility test for "Only Visible" aimbot.
bool IsEnemyVisible(void* player, void* localPlayer) {
    if (!player) return false;
    void* cam = get_main();
    if (!cam) return false;
    Vector3 head = GetHeadPosition(player);
    Vector3 chest = GetChestPosition(player);
    Vector3 vh = WorldToViewpoint(cam, head, 2);
    Vector3 vc = WorldToViewpoint(cam, chest, 2);
    bool headIn = vh.z > 0.0f && vh.x >= -0.05f && vh.x <= 1.05f && vh.y >= -0.05f && vh.y <= 1.05f;
    bool chestIn = vc.z > 0.0f && vc.x >= -0.05f && vc.x <= 1.05f && vc.y >= -0.05f && vc.y <= 1.05f;
    if (!headIn && !chestIn) return false;
    if (!OB56IC::linecastAvailable()) return get_IsVisible(player);
    if (headIn && HasLineOfSightTo(head, localPlayer)) return true;
    if (chestIn && HasLineOfSightTo(chest, localPlayer)) return true;
    return false;
}

bool IsWithinFOV(float x, float y, float centerX, float centerY, float fovRadius) {
    float dx = x - centerX;
    float dy = y - centerY;
    return (dx * dx + dy * dy) <= (fovRadius * fovRadius);
}

Quaternion GetRotationToLocation(Vector3 targetLocation, float y_bias, Vector3 myLoc) {
    Vector3 direction = (targetLocation + Vector3(0, y_bias, 0)) - myLoc;
    return Quaternion::LookRotation(direction, Vector3::Up());
}

static void set_aim(void* player, Quaternion look) {
    if (player) OB56::call<void>(Offsets::set_aim,player,look,false);
}

void* targetEnemy = nullptr;
static void* aimProbTarget = nullptr;
static bool aimProbPass = true;
static bool silentOverrideActive = false;
static Quaternion silentSavedUserRot;
static void* silentCamTf = nullptr;
static Quaternion silentSavedCamRot;
static Vector3 silentCamOffset;
static bool silentWasFiring = false;

static void SilentAimRestoreIfActive() {
    if (!silentOverrideActive) return;
    void* match = Curent_Match();
    void* lp = match ? GetLocalPlayer(match) : nullptr;
    if (lp) set_aim(lp, silentSavedUserRot);
    silentOverrideActive = false;
    silentCamTf = nullptr;
}
static float lastTargetChangeTime = 0.0f;

bool IsTargetInPlayerView(void* player, void* target) {
    Vector3 playerForward = GetForward(Component_GetTransform(Camera_main())); 
    Vector3 playerToTarget = Vector3::Normalized(GetHeadPosition(target) - CameraMain(player));
    float angle = RAD2DEG(acos(fmaxf(-1.0f,fminf(1.0f,Vector3::Dot(playerForward, playerToTarget)))));

    return angle <= AimbotFOV / 6.0f;
}

struct BoneMovementTracker {
    Vector3 lastHip;
    int framesMoved = 0;
};

static std::unordered_map<void*, BoneMovementTracker> boneHistory;

std::vector<void*> GetEnemies(void* match) {
    std::vector<void*> enemies;

    if (!match) return enemies;

    void* localPlayer = GetLocalPlayer(match);
    if (!localPlayer) return enemies;

    IL2CppPlayerDict dict(*reinterpret_cast<void**>(reinterpret_cast<uintptr_t>(match)+Offsets::MatchPlayers));
    if (!dict.isValid()) return enemies;
    for (int i = 0; i < dict.getCount(); ++i) {
        void* player = dict.getPlayer(i);
        if (!player || player == localPlayer) continue;

        if (IsTeammate(player)) continue;
        if (!get_main()) continue;
        if (!IsAvatar(player)) continue; 
        if (get_maxHP(player) <= 0 || get_HP(player) <= 0) continue;
        if (!get_isLiving(player)) continue;
        if (!GetTransform(player)) continue;

        Vector3 pos = GetPlayerLocation(player);
        if ((pos.x == 0 && pos.y == 0 && pos.z == 0) ||
            !std::isfinite(pos.x) || !std::isfinite(pos.y) || !std::isfinite(pos.z)) continue;
        if (fabs(pos.x) > 10000 || fabs(pos.y) > 10000 || fabs(pos.z) > 10000) continue;

        Vector3 localPos = GetPlayerLocation(localPlayer);
        float distance = Vector3::Distance(pos, localPos);
        if (distance > 150.0f) continue;

        enemies.push_back(player);
    }

    return enemies;
}

void ClearBoneHistory() {
    boneHistory.clear();
}

void DrawText2(ImFont * _espFont, float fontSize, ImVec2 position, ImColor Color, const char *text, ImColor colorFilled)
{
    ImGui::GetBackgroundDrawList()->AddRectFilled(ImVec2(position.x - 3, position.y - 3), 
                                                  ImVec2(position.x + _espFont->CalcTextSizeA(fontSize, MAXFLOAT, 0.0f, text).x + 3, 
                                                         position.y + 12), colorFilled, 0, 0);
    ImDrawList* draw_list = ImGui::GetForegroundDrawList();
    draw_list->AddText(NULL, fontSize, position, Color, text);
}

void DrawEsp() {
    ImDrawList* drawList = ImGui::GetBackgroundDrawList();

    CGFloat screenWidth = [UIScreen mainScreen].bounds.size.width;
    CGFloat screenHeight = [UIScreen mainScreen].bounds.size.height;
    ImVec2 screenCenter(screenWidth / 2.0f, screenHeight / 2.0f);

    void* CurrentMatch = Curent_Match();
    void* LocalPlayer = GetLocalPlayer(CurrentMatch);
    void* Camera = Camera_main();
    void* mainCamera = get_main();

    if (!CurrentMatch) {
        ClearBoneHistory();
    }

    if (!LocalPlayer || !Camera || !mainCamera) {
        players.clear();
        targetEnemy = nullptr;
        return;
    }

    std::vector<void*> currentPlayers = GetEnemies(CurrentMatch);
    if (currentPlayers.empty()) { targetEnemy = nullptr; return; }

    int espDrawnCount = 0;
    for (void* player : currentPlayers) {
        if (!player || !get_main() || IsTeammate(player)) continue;

        Vector3 headPos3D = GetPlayerLocation(player) + Vector3(0, 1.5f, 0);
        Vector3 footPos3D = GetPlayerLocation(player) + Vector3(0, -0.15f, 0);

        bool onScreenHead = false;
        bool onScreenFoot = false;
        ImVec2 headScreen = world2screen_c(headPos3D, onScreenHead);
        ImVec2 footScreen = world2screen_c(footPos3D, onScreenFoot);
        if (!onScreenHead || !onScreenFoot) continue;

        float boxHeight = fabs(headScreen.y - footScreen.y);
        float boxWidth = boxHeight * 0.6f;
        if (boxHeight < 2.0f || boxHeight > 2000.0f) continue;

        Vector3 playerLoc = GetPlayerLocation(player);
        Vector3 cameraLoc = GetPlayerLocation(get_main());
        float distance = Vector3::Distance(playerLoc, cameraLoc);
        if (distance > 150.0f) continue;

        ImVec2 topLeft(footScreen.x - boxWidth / 2.0f, headScreen.y);
        ImVec2 bottomRight(footScreen.x + boxWidth / 2.0f, footScreen.y);

        ImVec2 screenTopCenter(screenWidth / 2.0f, 0.0f);
        ImVec2 boxTopCenter((topLeft.x + bottomRight.x) / 2.0f, topLeft.y);

        espDrawnCount++;
        if (ESPLine) drawList->AddLine(screenTopCenter, boxTopCenter, EspColor(espLineColor), 0.4f);
        if (ESPBox) {
            ImColor boxColor = EspColor(espBoxColor);
            if (ESPDynamicBox) {
                bool visible = OB56IC::linecastAvailable()
                    ? (HasLineOfSightTo(GetHeadPosition(player), LocalPlayer) ||
                       HasLineOfSightTo(GetChestPosition(player), LocalPlayer))
                    : get_IsVisible(player);
                boxColor = visible ? ImColor(255, 255, 255, 255) : ImColor(255, 45, 45, 255);
            }
            drawList->AddRect(topLeft, bottomRight, boxColor, 0.0f, 0, 1.0f);
        }

        if (get_isLiving(player)) {
            int health = get_HP(player);
            int maxhp = get_maxHP(player);

            float boxCenterX = (topLeft.x + bottomRight.x) / 2.0f;
            float healthFrac = (maxhp > 0) ? (float)health / (float)maxhp : 0.0f;
            if (healthFrac < 0.0f) healthFrac = 0.0f;
            if (healthFrac > 1.0f) healthFrac = 1.0f;

            // Thin vertical HP bar on the left of the box (no floating plate on top)
            if (ESPHealth && boxHeight > 8.0f) {
                float barW = 1.5f;
                float barX = topLeft.x - barW - 2.0f;
                float barTop = topLeft.y;
                float barBottom = bottomRight.y;
                drawList->AddRectFilled(ImVec2(barX, barTop), ImVec2(barX + barW, barBottom), ImColor(0, 0, 0, 120), 0.75f);
                if (healthFrac > 0.0f) {
                    float fillTop = barBottom - (barBottom - barTop) * healthFrac;
                    ImColor healthColor = get_IsDieing(player)
                        ? ImColor(255, 40, 40, 255)
                        : collerp(ImColor(1.0f, 0.15f, 0.15f, 1.0f), EspColor(espHealthColor), healthFrac);
                    drawList->AddRectFilled(ImVec2(barX, fillTop), ImVec2(barX + barW, barBottom), healthColor, 0.75f);
                }
            }

            if (ESPName) {
                std::string nickname = IsClientBot(player) ? "BOT" : getPlayerNickname(player);
                if (!nickname.empty()) {
                    float fontSize = 11.0f;
                    ImVec2 textSize = ImGui::GetFont()->CalcTextSizeA(fontSize, FLT_MAX, 0.0f, nickname.c_str());
                    ImVec2 namePos(boxCenterX - textSize.x / 2.0f, topLeft.y - textSize.y - 4.0f);
                    drawList->AddText(ImGui::GetFont(), fontSize, namePos, EspColor(espNameColor), nickname.c_str());
                }
            }

            if (ESPDistance) {
                char distanceText[32];
                sprintf(distanceText, "[%dM]", (int)lroundf(distance));
                float fontSize = 11.0f;
                ImVec2 textSize = ImGui::GetFont()->CalcTextSizeA(fontSize, FLT_MAX, 0.0f, distanceText);
                ImVec2 distPos(boxCenterX - textSize.x / 2.0f, bottomRight.y + 3.0f);
                drawList->AddText(ImGui::GetFont(), fontSize, distPos, EspColor(espDistanceColor), distanceText);
            }

            if (ESPSkeleton) {
                Vector3 head = GetHeadPosition(player);
                Vector3 hip = GetHipPosition(player);
                Vector3 neck = head - Vector3(0, 0.15f, 0);
                Vector3 leftShoulder = GetLeftShoulderPosition(player);
                Vector3 rightShoulder = GetRightShoulderPosition(player);
                Vector3 leftHand = GetLeftHandPosition(player);
                Vector3 rightHand = GetRightHandPosition(player);
                Vector3 leftForeArm = GetLeftForeArmPosition(player);
                Vector3 rightForeArm = GetRightForeArmPosition(player);
                Vector3 leftAnkle = GetLeftAnklePosition(player);
                Vector3 rightAnkle = GetRightAnklePosition(player);
                Vector3 leftToe = GetLeftToePosition(player);
                Vector3 rightToe = GetRightToePosition(player);

                ImColor skeletonColor = EspColor(espSkeletonColor);

                ImVec2 screenHead = world2screen_i(head);
                ImVec2 screenNeck = world2screen_i(neck);
                ImVec2 screenHip = world2screen_i(hip);
                ImVec2 screenLeftShoulder = world2screen_i(leftShoulder);
                ImVec2 screenRightShoulder = world2screen_i(rightShoulder);
                ImVec2 screenLeftHand = world2screen_i(leftHand);
                ImVec2 screenRightHand = world2screen_i(rightHand);
                ImVec2 screenLeftForeArm = world2screen_i(leftForeArm);
                ImVec2 screenRightForeArm = world2screen_i(rightForeArm);
                ImVec2 screenLeftAnkle = world2screen_i(leftAnkle);
                ImVec2 screenRightAnkle = world2screen_i(rightAnkle);
                ImVec2 screenLeftToe = world2screen_i(leftToe);
                ImVec2 screenRightToe = world2screen_i(rightToe);

                drawList->AddLine(screenNeck, screenHip, skeletonColor, 0.7f);
                drawList->AddLine(screenNeck, screenLeftShoulder, skeletonColor, 0.7f);
                drawList->AddLine(screenNeck, screenRightShoulder, skeletonColor, 0.7f);
                drawList->AddLine(screenLeftShoulder, screenLeftForeArm, skeletonColor, 0.7f);
                drawList->AddLine(screenRightShoulder, screenRightForeArm, skeletonColor, 0.7f);
                drawList->AddLine(screenLeftForeArm, screenLeftHand, skeletonColor, 0.7f);
                drawList->AddLine(screenRightForeArm, screenRightHand, skeletonColor, 0.7f);
                drawList->AddLine(screenHip, screenLeftAnkle, skeletonColor, 0.7f);
                drawList->AddLine(screenHip, screenRightAnkle, skeletonColor, 0.7f);
                drawList->AddLine(screenLeftAnkle, screenLeftToe, skeletonColor, 0.7f);
                drawList->AddLine(screenRightAnkle, screenRightToe, skeletonColor, 0.7f);
            }
        }
    }

    if (ESPCount && espDrawnCount > 0) {
        char countText[16];
        sprintf(countText, "%d", espDrawnCount);
        const char* label = "Enemies";
        float baseSize = espCountSize;
        if (baseSize < 10.0f) baseSize = 10.0f;
        if (baseSize > 40.0f) baseSize = 40.0f;
        float fontSize = baseSize * 0.62f;
        float countFontSize = fontSize * 0.86f;
        ImFont* font = ImGui::GetFont();
        ImVec2 labelSize = font->CalcTextSizeA(fontSize, FLT_MAX, 0.0f, label);
        ImVec2 countSize = font->CalcTextSizeA(countFontSize, FLT_MAX, 0.0f, countText);

        float pillH = baseSize * 1.85f;
        float badgeD = pillH * 0.68f;
        float iconW = fontSize * 1.05f;
        float padL = pillH * 0.42f;
        float gap = fontSize * 0.42f;
        float padR = pillH * 0.16f;
        float totalW = padL + iconW + gap + labelSize.x + gap + badgeD + padR;

        float centerX = screenWidth / 2.0f;
        float top = screenHeight * 0.075f;
        ImVec2 pillMin(centerX - totalW / 2.0f, top);
        ImVec2 pillMax(centerX + totalW / 2.0f, top + pillH);
        float radius = pillH * 0.5f;
        ImColor accent = EspColor(espCountColor);
        ImColor iconColor(139, 108, 255, 255);

        drawList->AddRectFilled(pillMin, pillMax, ImColor(13, 15, 24, 235), radius);
        drawList->AddRect(pillMin, pillMax, ImColor(255, 255, 255, 28), radius, 0, 1.0f);

        float centerY = top + pillH / 2.0f;
        float iconX = pillMin.x + padL;
        float headR = iconW * 0.23f;
        drawList->AddCircleFilled(ImVec2(iconX + iconW * 0.5f, centerY - iconW * 0.20f), headR, iconColor);
        drawList->AddRectFilled(ImVec2(iconX + iconW * 0.16f, centerY - iconW * 0.02f),
                                ImVec2(iconX + iconW * 0.84f, centerY + iconW * 0.40f),
                                iconColor, iconW * 0.26f);

        float textX = iconX + iconW + gap;
        drawList->AddText(font, fontSize, ImVec2(textX, centerY - labelSize.y / 2.0f),
                          ImColor(240, 242, 248, 255), label);

        float badgeX = textX + labelSize.x + gap;
        ImVec2 badgeCenter(badgeX + badgeD / 2.0f, centerY);
        drawList->AddCircleFilled(badgeCenter, badgeD / 2.0f, accent);
        drawList->AddText(font, countFontSize,
                          ImVec2(badgeCenter.x - countSize.x / 2.0f, centerY - countSize.y / 2.0f),
                          ImColor(255, 255, 255, 255), countText);
    }
}

void AimbotRun() {
    ImDrawList* drawList = ImGui::GetBackgroundDrawList();

    CGFloat screenWidth = [UIScreen mainScreen].bounds.size.width;
    CGFloat screenHeight = [UIScreen mainScreen].bounds.size.height;
    ImVec2 screenCenter(screenWidth / 2.0f, screenHeight / 2.0f);
    Vector2 vecScreenCenter(screenCenter.x, screenCenter.y); 

    void* CurrentMatch = Curent_Match();
    if (!CurrentMatch) {
        SilentAimRestoreIfActive();
        ClearBoneHistory();
        return;
    }

    void* LocalPlayer = GetLocalPlayer(CurrentMatch);
    void* Camera = Camera_main();

    if (!LocalPlayer || !Camera) {
        SilentAimRestoreIfActive();
        targetEnemy = nullptr;
        ClearBoneHistory();
        return;
    }

    // Silent aim must work even when the main Aimbot switch is off.
    if (!Aimbot && !SilentAim) {
        SilentAimRestoreIfActive();
        silentWasFiring = false;
        targetEnemy = nullptr;
        return;
    }
    if (!SilentAim) SilentAimRestoreIfActive();

    std::vector<void*> currentPlayers = GetEnemies(CurrentMatch);
    if (currentPlayers.empty()) {
        SilentAimRestoreIfActive();
        silentWasFiring = false;
        targetEnemy = nullptr;
        return;
    }

    float closestDistance = FLT_MAX;
    void* closestEnemy = nullptr;
    float switchThreshold = 5.0f;

    if (targetEnemy && std::find(currentPlayers.begin(),currentPlayers.end(),targetEnemy)==currentPlayers.end()) targetEnemy=nullptr;
    if (targetEnemy && !ShouldIgnoreEnemy(targetEnemy) && !IsTeammate(targetEnemy)) {
        if (OnlyVisibleEnemies && !IsEnemyVisible(targetEnemy, LocalPlayer)) {
            targetEnemy = nullptr;
        } else {
            Vector3 targetPos = (AimTarget == 0) ? GetHeadPosition(targetEnemy) :
                                 (AimTarget == 1) ? (GetHeadPosition(targetEnemy) - Vector3(0, 0.15f, 0)) :
                                                    GetHipPosition(targetEnemy);
            bool onScreen = false;
            ImVec2 screenPos = world2screen_c(targetPos, onScreen);
            Vector2 vecScreenPos(screenPos.x, screenPos.y);

            float dist2D = Vector2::Distance(vecScreenCenter, vecScreenPos);

            if (onScreen && dist2D <= AimbotFOV &&
                Vector3::Distance(GetPlayerLocation(targetEnemy), CameraMain(LocalPlayer)) <= AimDis) {
                closestEnemy = targetEnemy;
                closestDistance = (AimMode == 0) ?
                    Vector3::Distance(targetPos, CameraMain(LocalPlayer)) :
                    dist2D;
            }
        }
    }

    for (void* enemy : currentPlayers) {
        if (!enemy || IsTeammate(enemy) || ShouldIgnoreEnemy(enemy)) continue;
        if (OnlyVisibleEnemies && !IsEnemyVisible(enemy, LocalPlayer)) continue;

        Vector3 targetPos = (AimTarget == 0) ? GetHeadPosition(enemy) :
                             (AimTarget == 1) ? (GetHeadPosition(enemy) - Vector3(0, 0.15f, 0)) :
                                                GetHipPosition(enemy);

        bool onScreen = false;
        ImVec2 screenPos = world2screen_c(targetPos, onScreen);
        if (!onScreen) continue;

        Vector2 vecScreenPos(screenPos.x, screenPos.y);
        float dist2D = Vector2::Distance(vecScreenCenter, vecScreenPos);
        if (dist2D > AimbotFOV) continue;

        float dist = (AimMode == 0) ?
            Vector3::Distance(targetPos, CameraMain(LocalPlayer)) :
            dist2D;

        if (Vector3::Distance(GetPlayerLocation(enemy), CameraMain(LocalPlayer)) > AimDis) continue;

        if (dist + switchThreshold < closestDistance) {
            closestDistance = dist;
            closestEnemy = enemy;
        }
    }

    bool firingNow = get_IsFiring(LocalPlayer);
    bool scoped = get_IsSighting(LocalPlayer);

    if (closestEnemy) {
        targetEnemy = closestEnemy;
        float prob = AimProb;
        if (prob < 1.0f) prob = 1.0f;
        if (prob > 100.0f) prob = 100.0f;
        bool rollNow = (closestEnemy != aimProbTarget) || (firingNow && !silentWasFiring);
        if (rollNow) {
            aimProbTarget = closestEnemy;
            aimProbPass = (prob >= 100.0f) || (((float)(rand() % 1000) / 10.0f) < prob);
        }
        silentWasFiring = firingNow;
        if (!aimProbPass) {
            if (SilentAim) SilentAimRestoreIfActive();
            return;
        }
        Vector3 targetPos = (AimTarget == 0) ? GetHeadPosition(closestEnemy) :
                             (AimTarget == 1) ? (GetHeadPosition(closestEnemy) - Vector3(0, 0.15f, 0)) :
                                                GetHipPosition(closestEnemy);

        Quaternion aimRot = GetRotationToLocation(targetPos, 0.0f, CameraMain(LocalPlayer));
        Quaternion currentRot = OB56::call<Quaternion>(Offsets::GetAimRotation,LocalPlayer);

        bool triggerOk = (AimWhen == 0 || (AimWhen == 1 && firingNow) || (AimWhen == 2 && scoped));

        if (SilentAim) {
            if (firingNow) {
                if (!silentOverrideActive) {
                    // Save the user's view and the camera offset once, at fire start.
                    silentSavedUserRot = currentRot;
                    silentCamTf = *reinterpret_cast<void**>(reinterpret_cast<uintptr_t>(LocalPlayer)+Offsets::CameraMain);
                    if (silentCamTf) {
                        silentSavedCamRot = GetRotation(silentCamTf);
                        Vector3 camPos = get_position(silentCamTf);
                        Vector3 playerPos = GetPlayerLocation(LocalPlayer);
                        silentCamOffset = camPos - playerPos;
                    }
                    silentOverrideActive = true;
                }
                // Point the player's aim at the target so the bullet goes there.
                set_aim(LocalPlayer, aimRot);
                // Put the camera back on the user's view so the image does not move.
                if (silentCamTf) {
                    OB56::call<void>(MetaFree::TransformSetPosition, silentCamTf, GetPlayerLocation(LocalPlayer) + silentCamOffset);
                    OB56IC::setTransformRotation(silentCamTf, silentSavedCamRot);
                }
            } else {
                SilentAimRestoreIfActive();
            }
        } else if (Aimbot && triggerOk) {
            Quaternion finalRot = Quaternion::Lerp(currentRot, aimRot, AimSpeed);
            set_aim(LocalPlayer, finalRot);
        }
    } else {
        targetEnemy = nullptr;
        silentWasFiring = false;
        SilentAimRestoreIfActive();
    }
}

#endif
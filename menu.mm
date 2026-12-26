#import <UIKit/UIKit.h>
#import <CoreText/CoreText.h>
#include "PanelIdentity.h"
#include "RequireESP/Runtime.h"
#import "menu.h"
#import "icons.h"
#import "fonts.h"
#import <dlfcn.h>
#import <objc/runtime.h>
#import <objc/message.h>
#import "load/load.h"
#import "load/globals.h"
#import "load/imguiload.h"
#import "AppLanguageBridge.h"
#import "Obfuscate.h"
#import "load/StreamerModeProtect.h"
#import <CommonCrypto/CommonCryptor.h>

#pragma clang diagnostic push
#pragma clang diagnostic ignored "-Warc-performSelector-leaks"

#define menuContainer    _kNhz28MfAL9o
#define sidebarView      _PxYqLm9R7TuE
#define contentView      _Zq3uAj94kVbL
#define aimbotView       _QpWkzN7LmD9R
#define visualsView      _Yz83fLpKAd2w
#define miscView         _VqZ4TruM8xNc
#define weaponView       _x4TbL7pRtWqL
#define settingsView     _NaDk97vPq1Mf
#define accountView      _fKzRmX9Wo8Bd
#define versionView      _EwYtZb2UcK4n
#define currentTab       _pTrmW8ZjAo3X
#define initialTouchPoint _RqZmLp7bMc5D

#define iconEye          _IkNaKc7QWmv1
#define iconAimbot       _ZxWvLm1BoPr8
#define iconMisc         _Lt4MvNzpK1Df
#define iconWeapon       _WxP1z9KmRoAv
#define iconSettings     _KaR7XoJmTzLn
#define iconAccount      _QwZnKp8MdJoE
#define iconVersion      _YlXwVrMb0AcL
#define iconCheck        _CrZmLx9KqBp0
#define iconWarning      _BvZmNt6PoRcD
#define iconSave _mRz81DfKwTqL
#define arrowDown _xNg72VpOyMzR

#define fontRegular      _AoPvJt9ZwRmL
#define fontSemiBold     _XrTvKoMw3Bd9

#define imageFromBase64 _dLq35VcJyUaR
#define registerFontFromBase64 _sNk49XpBmEtG

#define handlePan _nWo53CxYuEwL
#define gestureRecognizer _fNz82WkBtMeY
#define shouldReceiveTouch _vTp91LrXeOqD

#define buildVersionViewInto _aFx91TrLbXpC
#define buildAccountViewInto _kPz82YtGcNmW
#define buildSettingsViewInto _jDx73WqLtOyF
#define buildWeaponViewInto _vRk64AsLqNeD
#define buildMiscViewInto _rXy84QwLnMvD
#define buildVisualsViewInto _gJu19EcLpAzB
#define buildAimbotViewInto _tBh53KrXuQnM
#define startY _jUy45DsWnQoL
#define addSectionHeaderTo _sHd52XmKpQwR

#define closeOpenComboFromTap _zXw61NeCoTfR

#define addComboBoxTo _vLa27RhGpYqE
#define atY _qZw47BmLoPxN
#define withTitle _eNc92SdXtFwL
#define selectedIndex _bYq31LtPwMxJ
#define hasWarning _zXw61NeCoT13d

#define addSliderTo _sLp45MwXtZcV
#define withText _vEz29RnCfQoP
#define valueRef _kTu39OwMaCvX
#define min _pDz18RfWtMzL
#define max _zLq71EvBnXaS

#define addCheckboxTo _yHt92XbQeUwA
#define enabledRef _jRx83WqMzNtP
#define isWarning _lFt93QoVaNwD

#define addColorPickerTo _kWe48NpGrYbL
#define colorRef _cVf27HoRaLqK
#define title _uFp38NxQmEtB

#define showFloatingInputAboveKeyboard _eSa72IqDnTyJ
#define finishFloatingInput _zRt63UxCyPfL
#define keyboardWillShow _nYw85MbWkStV
#define keyboardWillHide _bJq18VfNcOtZ
#define findFloatingInput _vXc53PtYsEdM
#define handleHexFieldChange _rGh41OzXtPwM

#define addActionButtonTo _pNy62FbKsTrQ
#define withIcon _mTy85RcLqQnX
#define iconTint _hZq28UdMnPvE
#define actionBlock _vLk49YrAzBpH

#define GetLinkedColorFromLabel _fQm96LxCtNuA
#define label _wMz42SnKrTyJ
#define saveSettings _bWy30DpKqLtC

#define loadSettings _XzK94LmBtJpW
#define resetSettingsToDefaults _TvQ83NcRvYhF

#define menuAlpha _JmP72VrQaLcZ
#define iconRestore _DnW58HtZxKoE

#define buildSidebar _vGr84NzTcLpW

#define handleWarningPress _nDz38LoCrJmS
#define updateContentView _wFk28MvTbYxL
#define _handleTapGesture _qVg64EkBnTuP
#define didTapTab _mUx73KsWiAoZ
#define animated _yZhxEvB1dVwU

#define _xR3mZ28JqU1o _mKXkuH8WZzg7
#define set_xR3mZ28JqU1o _wWrL9ppo79Vi

#define _a9DkPq7LsTv0 _1iKVEJDE2vRW
#define from _TVSjF2xLvN57
#define navigation _7UXX4pnnpA4x
#define paramter _c77Z24v0to35
#define cxx_destruct _3a1Ur9xzuzJL

@interface _a9DkPq7LsTv0 : UIView
@property (nonatomic, strong) NSArray<UIView *> *_xR3mZ28JqU1o;
@end

@implementation _a9DkPq7LsTv0
- (BOOL)pointInside:(CGPoint)point withEvent:(UIEvent *)event {
    for (UIView *view in self._xR3mZ28JqU1o) {
        if (view && [view window]) {
            CGPoint pointInView = [self convertPoint:point toView:view];
            if ([view pointInside:pointInView withEvent:event]) {
                return NO; 
            }
        }
    }
    return [super pointInside:point withEvent:event];
}
@end

@interface _vGr84NzTcLpW : UILabel
@property (nonatomic, assign) UIEdgeInsets textInsets;
@end

@implementation _vGr84NzTcLpW

- (instancetype)initWithFrame:(CGRect)frame {
    if (self = [super initWithFrame:frame]) {
        self.textInsets = UIEdgeInsetsMake(0, 8, 0, 8);
    }
    return self;
}

- (void)drawTextInRect:(CGRect)rect {
    [super drawTextInRect:UIEdgeInsetsInsetRect(rect, self.textInsets)];
}

- (CGSize)intrinsicContentSize {
    CGSize size = [super intrinsicContentSize];
    size.width += self.textInsets.left + self.textInsets.right;
    size.height += self.textInsets.top + self.textInsets.bottom;
    return size;
}
@end

static _m1Bf03WvGkXe *gMenuController = nil;
static int selectedColorIndex = 0;
static UIColor *strongColor = nil;
UIColor *panelAccentColor = nil;

typedef NS_ENUM(NSUInteger, MenuTab) {
    MenuTabVisuals = 0,
    MenuTabAimbot  = 1,
    MenuTabWeapon  = 2,
    MenuTabMisc    = 3,
    MenuTabSettings= 4,
    MenuTabAccount = 5,
    MenuTabVersion = 6
};

static UIColor *flkColor(void)   { return [UIColor colorWithRed:10/255.0 green:10/255.0 blue:12/255.0 alpha:1.0]; }
static UIColor *flkBg(void)      { return [UIColor colorWithRed:14/255.0 green:14/255.0 blue:17/255.0 alpha:1.0]; }
static UIColor *flkSidebar(void) { return [UIColor colorWithRed:17/255.0 green:17/255.0 blue:20/255.0 alpha:1.0]; }
static UIColor *flkCard(void)    { return [UIColor colorWithRed:24/255.0 green:24/255.0 blue:29/255.0 alpha:1.0]; }
static UIColor *flkTrack(void)   { return [UIColor colorWithRed:46/255.0 green:46/255.0 blue:54/255.0 alpha:1.0]; }
static UIColor *flkLine(void)    { return [UIColor colorWithRed:34/255.0 green:34/255.0 blue:40/255.0 alpha:1.0]; }
static UIColor *flkText(void)    { return [UIColor colorWithRed:0.95 green:0.95 blue:0.96 alpha:1.0]; }
static UIColor *flkSub(void)     { return [UIColor colorWithRed:0.55 green:0.55 blue:0.60 alpha:1.0]; }

@implementation _m1Bf03WvGkXe {
    UIView *menuContainer;
    UIView *sidebarView;
    UIView *contentView;
    UIView *aimbotView;
    UIView *visualsView;
    UIView *miscView;
    UIView *weaponView;
    UIView *settingsView;
    UIView *accountView;
    UIView *versionView;
    MenuTab currentTab;
    CGPoint initialTouchPoint;
    float menuAlpha;
    UILabel *topTitleLabel;
    UIButton *accentPillButton;
}

static NSInteger lastToggledVisualIndex = -1;
static BOOL lastToggledStreamer = NO;
bool StreamerMode = false;
BOOL headerNeedsLanguageRefresh = NO;
static UIImage *iconAimbot   = nil;
static UIImage *iconEye      = nil;
static UIImage *iconMisc     = nil;
static UIImage *iconWeapon   = nil;
static UIImage *iconSettings = nil;
static UIImage *iconAccount  = nil;
static UIImage *iconVersion  = nil;
static UIImage *iconCheck    = nil;
static UIImage *iconWarning  = nil;
static UIImage *iconSave     = nil;
static UIImage *iconRestore  = nil;
static UIImage *arrowDown    = nil;

static UIFont *fontRegular   = nil;
static UIFont *fontSemiBold  = nil;

bool norecoil = false;
bool forceHighFPS = false;
bool resetguest = false;
bool swapweapon = false;
bool infiniteAmmo = false;
bool allowShootWhileMoving = false;
bool fastReload = false;

#define LOAD_BOOL(v) { \
    NSString *k = [NSString stringWithUTF8String:ENCRYPT_CSTR(#v)]; \
    if ([defaults objectForKey:k]) v = [defaults boolForKey:k]; \
}

#define LOAD_INT_DEFAULT(v, def) { \
    NSString *k = [NSString stringWithUTF8String:ENCRYPT_CSTR(#v)]; \
    v = [defaults objectForKey:k] ? [defaults integerForKey:k] : def; \
}

#define LOAD_FLOAT_DEFAULT(v, def) { \
    NSString *k = [NSString stringWithUTF8String:ENCRYPT_CSTR(#v)]; \
    v = [defaults objectForKey:k] ? [defaults floatForKey:k] : def; \
}

__attribute__((always_inline)) NSString *EncryptedSettingsPath() {
    const char *pathCstr = oxorany("Library/Preferences/.ff5656_ob56preferences");
    return [NSHomeDirectory() stringByAppendingPathComponent:[NSString stringWithUTF8String:pathCstr]];
}

__attribute__((always_inline)) NSData *AESKeyData() {
    const char *keyCstr = oxorany("Xv3Z!q2@7bNh#R94kLmQpT0cYwAzEfGu");
    return [NSData dataWithBytes:keyCstr length:strlen(keyCstr)];
}

__attribute__((always_inline)) NSData *AESIVData() {
    const char *ivCstr = oxorany("v8Tn#m5GzAqX2LpW");
    return [NSData dataWithBytes:ivCstr length:strlen(ivCstr)];
}

NSData *aesEncrypt(NSData *data, NSData *key, NSData *iv) {
    size_t outLength;
    NSMutableData *cipherData = [NSMutableData dataWithLength:data.length + kCCBlockSizeAES128];
    CCCryptorStatus result = CCCrypt(kCCEncrypt, kCCAlgorithmAES, kCCOptionPKCS7Padding,
                                     key.bytes, key.length, iv.bytes,
                                     data.bytes, data.length,
                                     cipherData.mutableBytes, cipherData.length, &outLength);
    if (result == kCCSuccess) {
        cipherData.length = outLength;
        return cipherData;
    }
    return nil;
}

NSData *aesDecrypt(NSData *data, NSData *key, NSData *iv) {
    size_t outLength;
    NSMutableData *decryptedData = [NSMutableData dataWithLength:data.length];
    CCCryptorStatus result = CCCrypt(kCCDecrypt, kCCAlgorithmAES, kCCOptionPKCS7Padding,
                                     key.bytes, key.length, iv.bytes,
                                     data.bytes, data.length,
                                     decryptedData.mutableBytes, decryptedData.length, &outLength);
    if (result == kCCSuccess) {
        decryptedData.length = outLength;
        return decryptedData;
    }
    return nil;
}

- (void)saveSettings {
    NSDictionary<NSString *, id> *dict = @{
        @(oxorany("saved_language")): @(currentLanguage),
        @(oxorany("ESPEnable")): @(ESPEnable),
        @(oxorany("ESPLine")): @(ESPLine),
        @(oxorany("ESPBox")): @(ESPBox),
        @(oxorany("ESP2DBox")): @(ESP2DBox),
        @(oxorany("ESP3DBox")): @(ESP3DBox),
        @(oxorany("ESP3DBox2")): @(ESP3DBox2),
        @(oxorany("ESPCount")): @(ESPCount),
        @(oxorany("ESPArrow")): @(ESPArrow),
        @(oxorany("ESPArrow2")): @(ESPArrow2),
        @(oxorany("ESPHealth")): @(ESPHealth),
        @(oxorany("ESPHealth2")): @(ESPHealth2),
        @(oxorany("ESPName")): @(ESPName),
        @(oxorany("ESPOutline")): @(ESPOutline),
        @(oxorany("ESPDistance")): @(ESPDistance),
        @(oxorany("ESPDistance2")): @(ESPDistance2),
        @(oxorany("RS")): @(RS),
        @(oxorany("ESPSkeleton")): @(ESPSkeleton),
        @(oxorany("StreamerMode")): @(StreamerMode),
        @(oxorany("Aimbot")): @(Aimbot),
        @(oxorany("SilentAim")): @(SilentAim),
        @(oxorany("IgnoreBots")): @(IgnoreBots),
        @(oxorany("IgnoreKnocked")): @(IgnoreKnocked),
        @(oxorany("OnlyVisibleEnemies")): @(OnlyVisibleEnemies),
        @(oxorany("norecoil")): @(norecoil),
        @(oxorany("forceHighFPS")): @(forceHighFPS),
        @(oxorany("resetguest")): @(resetguest),
        @(oxorany("swapweapon")): @(swapweapon),
        @(oxorany("fastReload")): @(fastReload),
        @(oxorany("enableESP")): @(enableESP),
        @(oxorany("sliderDistanceValue")): @(sliderDistanceValue),
        @(oxorany("AimbotFOV")): @(AimbotFOV),
        @(oxorany("Fov")): @(Fov),
        @(oxorany("AimDis")): @(AimDis),
        @(oxorany("AimCheck")): @(AimCheck),
        @(oxorany("AimType")): @(AimType),
        @(oxorany("AimWhen")): @(AimWhen),
        @(oxorany("AimMode")): @(AimMode),
        @(oxorany("AimTarget")): @(AimTarget),
        @(oxorany("menuAlpha")): @(menuAlpha),
        @(oxorany("selectedColorIndex")): @(selectedColorIndex)
    };

    NSData *plistData = [NSPropertyListSerialization dataWithPropertyList:dict format:NSPropertyListBinaryFormat_v1_0 options:0 error:nil];
    NSData *encrypted = aesEncrypt(plistData, AESKeyData(), AESIVData());
    if (encrypted) {
        [encrypted writeToFile:EncryptedSettingsPath() atomically:YES];
    }
}

- (void)loadSettings {
    NSData *data = [NSData dataWithContentsOfFile:EncryptedSettingsPath()];
    if (!data) {
        [self resetSettingsToDefaults];
        return;
    }

    NSData *decrypted = aesDecrypt(data, AESKeyData(), AESIVData());
    if (!decrypted) {
        [self resetSettingsToDefaults];
        return;
    }

    NSError *error = nil;
    NSDictionary *dict = [NSPropertyListSerialization propertyListWithData:decrypted
                                                                   options:NSPropertyListImmutable
                                                                    format:nil
                                                                     error:&error];
    if (![dict isKindOfClass:[NSDictionary class]] || error) {
        [self resetSettingsToDefaults];
        return;
    }

    currentLanguage = (AppLanguage)[dict[@(oxorany("saved_language"))] intValue];
    ESPEnable = [dict[@(oxorany("ESPEnable"))] boolValue];
    ESPLine = [dict[@(oxorany("ESPLine"))] boolValue];
    ESPBox = [dict[@(oxorany("ESPBox"))] boolValue];
    ESP2DBox = [dict[@(oxorany("ESP2DBox"))] boolValue];
    ESP3DBox = [dict[@(oxorany("ESP3DBox"))] boolValue];
    ESP3DBox2 = [dict[@(oxorany("ESP3DBox2"))] boolValue];
    ESPCount = [dict[@(oxorany("ESPCount"))] boolValue];
    ESPArrow = [dict[@(oxorany("ESPArrow"))] boolValue];
    ESPArrow2 = [dict[@(oxorany("ESPArrow2"))] boolValue];
    ESPHealth = [dict[@(oxorany("ESPHealth"))] boolValue];
    ESPHealth2 = [dict[@(oxorany("ESPHealth2"))] boolValue];
    ESPName = [dict[@(oxorany("ESPName"))] boolValue];
    ESPOutline = [dict[@(oxorany("ESPOutline"))] boolValue];
    ESPDistance = [dict[@(oxorany("ESPDistance"))] boolValue];
    ESPDistance2 = [dict[@(oxorany("ESPDistance2"))] boolValue];
    RS = [dict[@(oxorany("RS"))] boolValue];
    ESPSkeleton = [dict[@(oxorany("ESPSkeleton"))] boolValue];
    StreamerMode = [dict[@(oxorany("StreamerMode"))] boolValue];
    Aimbot = [dict[@(oxorany("Aimbot"))] boolValue];
    SilentAim = [dict[@(oxorany("SilentAim"))] boolValue];
    IgnoreBots = [dict[@(oxorany("IgnoreBots"))] boolValue];
    IgnoreKnocked = [dict[@(oxorany("IgnoreKnocked"))] boolValue];
    OnlyVisibleEnemies = [dict[@(oxorany("OnlyVisibleEnemies"))] boolValue];
    norecoil = [dict[@(oxorany("norecoil"))] boolValue];
    forceHighFPS = [dict[@(oxorany("forceHighFPS"))] boolValue];
    resetguest = [dict[@(oxorany("resetguest"))] boolValue];
    swapweapon = [dict[@(oxorany("swapweapon"))] boolValue];
    fastReload = [dict[@(oxorany("fastReload"))] boolValue];
    enableESP = [dict[@(oxorany("enableESP"))] boolValue];
    Fov = [dict[@(oxorany("Fov"))] boolValue];

    sliderDistanceValue = [dict[@(oxorany("sliderDistanceValue"))] floatValue];
    AimbotFOV = [dict[@(oxorany("AimbotFOV"))] floatValue];
    AimDis = [dict[@(oxorany("AimDis"))] floatValue];

    AimCheck = [dict[@(oxorany("AimCheck"))] intValue];
    AimType = [dict[@(oxorany("AimType"))] intValue];
    AimWhen = [dict[@(oxorany("AimWhen"))] intValue];
    AimMode = [dict[@(oxorany("AimMode"))] intValue];
    AimTarget = [dict[@(oxorany("AimTarget"))] intValue];

    menuAlpha = [dict[@(oxorany("menuAlpha"))] floatValue];
    if (menuAlpha <= 0.0f) menuAlpha = 1.0f;
    selectedColorIndex = [dict[@(oxorany("selectedColorIndex"))] intValue];

    if (!colorValues || selectedColorIndex < 0 || selectedColorIndex >= colorValues.count) {
        selectedColorIndex = 0;
    }

    self.panelAccentColor = colorValues[selectedColorIndex];
    panelAccentColor = self.panelAccentColor;
}

- (void)resetSettingsToDefaults {
    currentLanguage = AppLanguageEnglish;
    menuAlpha = 1.0f;

    ESPEnable = false;
    ESPLine = false;
    ESPBox = false;
    ESP2DBox = false;
    ESP3DBox = false;
    ESP3DBox2 = false;
    ESPCount = false;
    ESPArrow = false;
    ESPArrow2 = false;
    ESPHealth = false;
    ESPHealth2 = false;
    ESPName = false;
    ESPOutline = false;
    ESPDistance = false;
    ESPDistance2 = false;
    RS = false;
    ESPSkeleton = false;
    StreamerMode = false;
    Fov = false;

    Aimbot = false;
    SilentAim = false;
    IgnoreBots = false;
    IgnoreKnocked = false;
    OnlyVisibleEnemies = false;

    norecoil = false;
    forceHighFPS = false;
    resetguest = false;
    swapweapon = false;
    enableESP = false;
    fastReload = false;

    sliderDistanceValue = 300.0f;
    AimbotFOV = 90.0f;
    AimDis = 150.0f;

    AimCheck = 0;
    AimType = 0;
    AimWhen = 1;
    AimMode = 1;
    AimTarget = 0;

    selectedColorIndex = 0;
    strongColor = [UIColor colorWithRed:0.8 green:0.5 blue:1.0 alpha:1.0];
    self.panelAccentColor = strongColor;
    panelAccentColor = self.panelAccentColor;

    const char *encPath = oxorany("Library/Preferences/.ff5656_ob56preferences");
    NSString *filePath = [NSHomeDirectory() stringByAppendingPathComponent:[NSString stringWithUTF8String:encPath]];
    NSFileManager *fm = [NSFileManager defaultManager];
    if ([fm fileExistsAtPath:filePath]) {
        NSError *error = nil;
        [fm removeItemAtPath:filePath error:&error];
    }

    [self saveSettings];
}

- (NSArray<NSString *> *)localizedColorNames {
    return @[
        LocalizedStringObjC(ENCRYPT_NS("Purple")),
        LocalizedStringObjC(ENCRYPT_NS("Red")),
        LocalizedStringObjC(ENCRYPT_NS("Cyan")),
        LocalizedStringObjC(ENCRYPT_NS("Dark Blue")),
        LocalizedStringObjC(ENCRYPT_NS("Yellow")),
        LocalizedStringObjC(ENCRYPT_NS("Green")),
        LocalizedStringObjC(ENCRYPT_NS("Orange")),
        LocalizedStringObjC(ENCRYPT_NS("Pink")),
        LocalizedStringObjC(ENCRYPT_NS("Teal")),
        LocalizedStringObjC(ENCRYPT_NS("Indigo")),
        LocalizedStringObjC(ENCRYPT_NS("Lime")),
        LocalizedStringObjC(ENCRYPT_NS("Brown")),
        LocalizedStringObjC(ENCRYPT_NS("Sky Blue")),
        LocalizedStringObjC(ENCRYPT_NS("Rose")),
        LocalizedStringObjC(ENCRYPT_NS("Lavender")),
        LocalizedStringObjC(ENCRYPT_NS("Mint")),
        LocalizedStringObjC(ENCRYPT_NS("Coral")),
        LocalizedStringObjC(ENCRYPT_NS("Turquoise")),
        LocalizedStringObjC(ENCRYPT_NS("Gold")),
        LocalizedStringObjC(ENCRYPT_NS("Silver")),
        LocalizedStringObjC(ENCRYPT_NS("Neon Green")),
        LocalizedStringObjC(ENCRYPT_NS("Neon Pink")),
        LocalizedStringObjC(ENCRYPT_NS("Deep Purple")),
        LocalizedStringObjC(ENCRYPT_NS("Crimson")),
        LocalizedStringObjC(ENCRYPT_NS("Electric Blue")),
        LocalizedStringObjC(ENCRYPT_NS("Sunset Orange"))
    ];
}

NSArray<UIColor *> *colorValues = @[
    [UIColor colorWithRed:0.8 green:0.5 blue:1.0 alpha:1.0],   // Purple
    [UIColor colorWithRed:1.0 green:0.3 blue:0.3 alpha:1.0],   // Red
    [UIColor colorWithRed:0.3 green:1.0 blue:1.0 alpha:1.0],   // Cyan
    [UIColor colorWithRed:0.2 green:0.4 blue:1.0 alpha:1.0],   // Dark Blue
    [UIColor colorWithRed:1.0 green:1.0 blue:0.4 alpha:1.0],   // Yellow
    [UIColor colorWithRed:0.3 green:1.0 blue:0.3 alpha:1.0],   // Green
    [UIColor colorWithRed:1.0 green:0.6 blue:0.2 alpha:1.0],   // Orange
    [UIColor colorWithRed:1.0 green:0.4 blue:0.7 alpha:1.0],   // Pink
    [UIColor colorWithRed:0.2 green:0.8 blue:0.8 alpha:1.0],   // Teal
    [UIColor colorWithRed:0.5 green:0.4 blue:0.9 alpha:1.0],   // Indigo
    [UIColor colorWithRed:0.8 green:1.0 blue:0.2 alpha:1.0],   // Lime
    [UIColor colorWithRed:0.6 green:0.4 blue:0.2 alpha:1.0],   // Brown
    [UIColor colorWithRed:0.53 green:0.81 blue:0.98 alpha:1.0], // Sky Blue
    [UIColor colorWithRed:1.0 green:0.55 blue:0.71 alpha:1.0],  // Rose
    [UIColor colorWithRed:0.9 green:0.9 blue:0.98 alpha:1.0],   // Lavender
    [UIColor colorWithRed:0.74 green:1.0 blue:0.78 alpha:1.0],  // Mint
    [UIColor colorWithRed:1.0 green:0.5 blue:0.31 alpha:1.0],   // Coral
    [UIColor colorWithRed:0.25 green:0.88 blue:0.82 alpha:1.0], // Turquoise
    [UIColor colorWithRed:1.0 green:0.84 blue:0.0 alpha:1.0],   // Gold
    [UIColor colorWithRed:0.75 green:0.75 blue:0.75 alpha:1.0], // Silver
    [UIColor colorWithRed:0.0 green:1.0 blue:0.0 alpha:1.0],    // Neon Green
    [UIColor colorWithRed:1.0 green:0.08 blue:0.58 alpha:1.0],  // Neon Pink
    [UIColor colorWithRed:0.4 green:0.0 blue:0.6 alpha:1.0],    // Deep Purple
    [UIColor colorWithRed:0.86 green:0.08 blue:0.24 alpha:1.0], // Crimson
    [UIColor colorWithRed:0.0 green:0.4 blue:1.0 alpha:1.0],    // Electric Blue
    [UIColor colorWithRed:1.0 green:0.37 blue:0.0 alpha:1.0]    // Sunset Orange
];

+ (instancetype)sharedInstance {
    static dispatch_once_t onceToken;
    static _m1Bf03WvGkXe *shared = nil;
    dispatch_once(&onceToken, ^{
        shared = [[self alloc] init];
    });
    return shared;
}

- (void)viewDidLoad {
    [super viewDidLoad];

    gMenuController = self;

    @try {
        [self loadSettings];
    } @catch (NSException *exception) {
        [self resetSettingsToDefaults];
    }

    if (!self.panelAccentColor) {
        self.panelAccentColor = colorValues[selectedColorIndex];
        panelAccentColor = self.panelAccentColor;
    }

    if (menuAlpha <= 0.0f) menuAlpha = 1.0f;

    CGFloat menuWidth = 430, menuHeight = 360;
    CGSize screenSize = UIScreen.mainScreen.bounds.size;
    CGRect menuFrame = CGRectMake((screenSize.width - menuWidth) / 2,
                                  (screenSize.height - menuHeight) / 2,
                                  menuWidth,
                                  menuHeight);

    menuContainer = [[UIView alloc] initWithFrame:menuFrame];
    menuContainer.alpha = menuAlpha;
    menuContainer.backgroundColor = flkColor();
    menuContainer.layer.cornerRadius = 18;
    menuContainer.layer.masksToBounds = YES;
    menuContainer.layer.borderWidth = 1.0;
    menuContainer.layer.borderColor = flkLine().CGColor;
    [self.view addSubview:menuContainer];

    CGFloat topHeight = 44;
    CGFloat sidebarWidth = 134;

    UIView *topBar = [[UIView alloc] initWithFrame:CGRectMake(0, 0, menuWidth, topHeight)];
    topBar.backgroundColor = flkColor();
    topBar.userInteractionEnabled = YES;
    [menuContainer addSubview:topBar];

    UIPanGestureRecognizer *pan = [[UIPanGestureRecognizer alloc] initWithTarget:self action:@selector(handlePan:)];
    pan.delaysTouchesBegan = NO;
    pan.cancelsTouchesInView = NO;
    [topBar addGestureRecognizer:pan];

    UITapGestureRecognizer *tap = [[UITapGestureRecognizer alloc] init];
    objc_setAssociatedObject(tap, "headerCallback", ^{
        __ZZeTgkAiCj();
    }, OBJC_ASSOCIATION_COPY_NONATOMIC);
    [tap addTarget:self action:@selector(_handleTapGesture:)];
    [topBar addGestureRecognizer:tap];

    NSArray<UIColor *> *dotColors = @[
        [UIColor colorWithRed:1.0 green:0.37 blue:0.34 alpha:1.0],
        [UIColor colorWithRed:1.0 green:0.74 blue:0.18 alpha:1.0],
        [UIColor colorWithRed:0.16 green:0.79 blue:0.25 alpha:1.0]
    ];
    for (int i = 0; i < 3; i++) {
        UIView *dot = [[UIView alloc] initWithFrame:CGRectMake(14 + i * 15, (topHeight - 10) / 2, 10, 10)];
        dot.backgroundColor = dotColors[i];
        dot.layer.cornerRadius = 5;
        dot.userInteractionEnabled = NO;
        [topBar addSubview:dot];
    }

    topTitleLabel = [[UILabel alloc] initWithFrame:CGRectMake(70, 0, menuWidth - 140, topHeight)];
    topTitleLabel.font = fontSemiBold ? [fontSemiBold fontWithSize:13] : [UIFont systemFontOfSize:13 weight:UIFontWeightSemibold];
    topTitleLabel.textColor = flkText();
    topTitleLabel.textAlignment = NSTextAlignmentCenter;
    topTitleLabel.userInteractionEnabled = NO;
    [topBar addSubview:topTitleLabel];

    accentPillButton = [UIButton buttonWithType:UIButtonTypeCustom];
    accentPillButton.frame = CGRectMake(menuWidth - 14 - 34, (topHeight - 22) / 2, 34, 22);
    accentPillButton.backgroundColor = self.panelAccentColor;
    accentPillButton.layer.cornerRadius = 11;
    [accentPillButton addTarget:self action:@selector(didTapAccentPill:) forControlEvents:UIControlEventTouchUpInside];
    [topBar addSubview:accentPillButton];

    UIView *topLine = [[UIView alloc] initWithFrame:CGRectMake(0, topHeight - 0.5, menuWidth, 0.5)];
    topLine.backgroundColor = flkLine();
    topLine.userInteractionEnabled = NO;
    [menuContainer addSubview:topLine];

    self.sidebarScroll = [[UIScrollView alloc] initWithFrame:CGRectMake(0, topHeight, sidebarWidth, menuHeight - topHeight)];
    self.sidebarScroll.showsVerticalScrollIndicator = NO;
    self.sidebarScroll.backgroundColor = flkSidebar();
    [menuContainer addSubview:self.sidebarScroll];

    sidebarView = [[UIView alloc] initWithFrame:CGRectZero];
    [self.sidebarScroll addSubview:sidebarView];

    contentView = [[UIView alloc] initWithFrame:CGRectMake(sidebarWidth, topHeight, menuWidth - sidebarWidth, menuHeight - topHeight)];
    contentView.backgroundColor = flkBg();
    [menuContainer addSubview:contentView];

    UIView *divider = [[UIView alloc] initWithFrame:CGRectMake(sidebarWidth - 0.5, topHeight, 0.5, menuHeight - topHeight)];
    divider.backgroundColor = flkLine();
    [menuContainer addSubview:divider];

    [self buildSidebar];
    [self updateContentView];
    [self updateTopTitle];
}

- (void)buildSidebar {
    for (UIView *sub in sidebarView.subviews) {
        [sub removeFromSuperview];
    }

    NSArray<NSString *> *tabTitles = @[
        @"ESP",
        LocalizedStringObjC(ENCRYPT_NS("Aimbot")),
        LocalizedStringObjC(ENCRYPT_NS("Weapon")),
        LocalizedStringObjC(ENCRYPT_NS("Misc")),
        LocalizedStringObjC(ENCRYPT_NS("Settings")),
        @"Info",
        LocalizedStringObjC(ENCRYPT_NS("Version"))
    ];

    NSArray<UIImage *> *tabIcons = @[iconEye, iconAimbot, iconWeapon, iconMisc, iconSettings, iconAccount, iconVersion];

    CGFloat width = self.sidebarScroll.bounds.size.width;
    CGFloat itemHeight = 34, spacing = 4, sideInset = 8, topInset = 10;
    CGFloat itemWidth = width - sideInset * 2;
    UIFont *regularFont = fontRegular ?: [UIFont systemFontOfSize:13];
    UIFont *activeFont = fontSemiBold ? [fontSemiBold fontWithSize:13] : [UIFont systemFontOfSize:13 weight:UIFontWeightSemibold];

    for (int i = 0; i < (int)tabTitles.count; i++) {
        BOOL selected = (i == (int)currentTab);

        UIView *tabItem = [[UIView alloc] initWithFrame:CGRectMake(0, topInset + i * (itemHeight + spacing), width, itemHeight)];
        tabItem.tag = 1000 + i;

        UIView *bg = [[UIView alloc] initWithFrame:CGRectMake(sideInset, 0, itemWidth, itemHeight)];
        bg.tag = 2000;
        bg.backgroundColor = selected ? [self.panelAccentColor colorWithAlphaComponent:0.20] : UIColor.clearColor;
        bg.layer.cornerRadius = 8;
        bg.userInteractionEnabled = NO;
        [tabItem addSubview:bg];

        UIImageView *iconView = [[UIImageView alloc] initWithFrame:CGRectMake(10, (itemHeight - 16) / 2, 16, 16)];
        iconView.tag = 3000;
        iconView.contentMode = UIViewContentModeScaleAspectFit;
        UIImage *iconImage = (i < (int)tabIcons.count) ? tabIcons[i] : nil;
        if (iconImage) {
            iconView.image = [iconImage imageWithRenderingMode:UIImageRenderingModeAlwaysTemplate];
        }
        iconView.tintColor = selected ? self.panelAccentColor : flkSub();
        [bg addSubview:iconView];

        UILabel *rowLabel = [[UILabel alloc] initWithFrame:CGRectMake(34, 0, itemWidth - 42, itemHeight)];
        rowLabel.font = selected ? activeFont : regularFont;
        rowLabel.textColor = selected ? flkText() : flkSub();
        rowLabel.text = tabTitles[i];
        rowLabel.tag = 4000;
        [bg addSubview:rowLabel];

        UIButton *tap = [[UIButton alloc] initWithFrame:CGRectMake(0, 0, width, itemHeight)];
        tap.backgroundColor = UIColor.clearColor;
        tap.tag = i;
        [tap addTarget:self action:@selector(didTapTab:) forControlEvents:UIControlEventTouchUpInside];
        [tabItem addSubview:tap];

        [sidebarView addSubview:tabItem];
    }

    CGFloat totalHeight = topInset + tabTitles.count * (itemHeight + spacing) + topInset;
    sidebarView.frame = CGRectMake(0, 0, width, totalHeight);
    self.sidebarScroll.contentSize = CGSizeMake(width, totalHeight);
}

- (void)didTapTab:(UIButton *)sender {
    NSInteger index = sender.tag;
    if (index == (NSInteger)currentTab) return;

    currentTab = (MenuTab)index;
    [self buildSidebar];
    [self updateContentView];
    [self updateTopTitle];
}

- (void)didTapAccentPill:(UIButton *)sender {
    if (colorValues.count == 0) return;
    selectedColorIndex = (selectedColorIndex + 1) % (int)colorValues.count;
    self.panelAccentColor = colorValues[selectedColorIndex];
    panelAccentColor = self.panelAccentColor;
    accentPillButton.backgroundColor = self.panelAccentColor;
    [self reloadAllViews];
}

- (void)reloadAllViews {
    if (aimbotView) { [aimbotView removeFromSuperview]; aimbotView = nil; }
    if (visualsView) { [visualsView removeFromSuperview]; visualsView = nil; }
    if (weaponView) { [weaponView removeFromSuperview]; weaponView = nil; }
    if (miscView) { [miscView removeFromSuperview]; miscView = nil; }
    if (settingsView) { [settingsView removeFromSuperview]; settingsView = nil; }
    if (accountView) { [accountView removeFromSuperview]; accountView = nil; }
    if (versionView) { [versionView removeFromSuperview]; versionView = nil; }

    accentPillButton.backgroundColor = self.panelAccentColor;
    [self buildSidebar];
    [self updateContentView];
    [self updateTopTitle];
}

- (NSString *)titleForCurrentTab {
    switch (currentTab) {
        case MenuTabVisuals:  return @"ESP";
        case MenuTabAimbot:   return LocalizedStringObjC(ENCRYPT_NS("Aimbot"));
        case MenuTabWeapon:   return LocalizedStringObjC(ENCRYPT_NS("Weapon"));
        case MenuTabMisc:     return LocalizedStringObjC(ENCRYPT_NS("Misc"));
        case MenuTabSettings: return LocalizedStringObjC(ENCRYPT_NS("Settings"));
        case MenuTabAccount:  return @"Info";
        case MenuTabVersion:  return LocalizedStringObjC(ENCRYPT_NS("Version"));
    }
    return @"";
}

- (void)updateTopTitle {
    if (!topTitleLabel) return;
    topTitleLabel.text = [NSString stringWithFormat:@"%s — %@", PanelTitle(), [self titleForCurrentTab]];
}

- (void)_handleTapGesture:(UIGestureRecognizer *)gesture {
    void (^block)(void) = objc_getAssociatedObject(gesture, "headerCallback");
    if (block) block();
}

__attribute__((always_inline)) void applyDiagonalMaskToView(UIView *view, CGFloat cutSize) {
    dispatch_async(dispatch_get_main_queue(), ^{
        CGFloat w = view.bounds.size.width;
        CGFloat h = view.bounds.size.height;
        CGFloat cut = cutSize;

        UIBezierPath *path = [UIBezierPath bezierPath];
        [path moveToPoint:CGPointMake(cut, 0)];
        [path addLineToPoint:CGPointMake(w, 0)];
        [path addLineToPoint:CGPointMake(w, h - cut)];
        [path addLineToPoint:CGPointMake(w - cut, h)];
        [path addLineToPoint:CGPointMake(0, h)];
        [path addLineToPoint:CGPointMake(0, cut)];
        [path closePath];

        CAShapeLayer *mask = [CAShapeLayer layer];
        mask.path = path.CGPath;
        view.layer.mask = mask;
    });
}

- (void)updateContentView {
    static dispatch_once_t onceToken;
    dispatch_once(&onceToken, ^{
        Class cls = [UITapGestureRecognizer class];
        SEL sel = NSSelectorFromString(@"addTargetBlock:");

        if (![cls instancesRespondToSelector:sel]) {
            IMP imp = imp_implementationWithBlock(^(id _self, void (^block)(UIGestureRecognizer *)) {
                objc_setAssociatedObject(_self, "block", block, OBJC_ASSOCIATION_COPY_NONATOMIC);
                [_self addTarget:_self action:@selector(_handleBlock:)];
            });

            class_addMethod(cls, sel, imp, "v@:@");

            class_addMethod(cls, @selector(_handleBlock:), imp_implementationWithBlock(^(id _self, UIGestureRecognizer *gesture) {
                void (^block)(UIGestureRecognizer *) = objc_getAssociatedObject(_self, "block");
                if (block) block(gesture);
            }), "v@:@");
        }
    });

    if (aimbotView) aimbotView.hidden = YES;
    if (visualsView) visualsView.hidden = YES;
    if (weaponView) weaponView.hidden = YES;
    if (miscView) miscView.hidden = YES;
    if (settingsView) settingsView.hidden = YES;
    if (accountView) accountView.hidden = YES;
    if (versionView) versionView.hidden = YES;

    for (UIView *sub in contentView.subviews) {
        if (sub.tag == 9999) {
            [sub removeFromSuperview];
        }
    }

    UIView *header = [[UIView alloc] initWithFrame:CGRectMake(18, 16, contentView.bounds.size.width - 36, 54)];
    header.tag = 9999;
    header.backgroundColor = UIColor.clearColor;
    [contentView addSubview:header];

    UIFont *headingFont = fontSemiBold ? [fontSemiBold fontWithSize:22] : [UIFont systemFontOfSize:22 weight:UIFontWeightBold];
    UIFont *subFont = fontRegular ? [fontRegular fontWithSize:12] : [UIFont systemFontOfSize:12];

    UILabel *heading = [[UILabel alloc] initWithFrame:CGRectMake(0, 0, header.bounds.size.width, 28)];
    heading.font = headingFont;
    heading.textColor = flkText();
    heading.text = [self titleForCurrentTab];
    [header addSubview:heading];

    int optionCount = 0;
    switch (currentTab) {
        case MenuTabVisuals:  optionCount = 7; break;
        case MenuTabAimbot:   optionCount = 10; break;
        case MenuTabWeapon:   optionCount = 1; break;
        case MenuTabMisc:     optionCount = 0; break;
        case MenuTabSettings: optionCount = 4; break;
        case MenuTabAccount:  optionCount = 1; break;
        case MenuTabVersion:  optionCount = 0; break;
    }

    if (optionCount > 0) {
        UILabel *subtitle = [[UILabel alloc] initWithFrame:CGRectMake(0, 30, header.bounds.size.width, 16)];
        subtitle.font = subFont;
        subtitle.textColor = flkSub();
        subtitle.text = optionCount == 1 ? @"1 option" : [NSString stringWithFormat:@"%d options", optionCount];
        [header addSubview:subtitle];
    }

    CGFloat startY = 16 + 54 + 6;
    CGRect contentFrame = CGRectMake(0, startY, contentView.bounds.size.width, contentView.bounds.size.height - startY);

    switch (currentTab) {
        case MenuTabVisuals:
            if (!visualsView) {
                visualsView = [[UIView alloc] initWithFrame:contentFrame];
                visualsView.backgroundColor = UIColor.clearColor;
                [self buildVisualsViewInto:visualsView startY:0];
                [contentView addSubview:visualsView];
            }
            visualsView.hidden = NO;
            break;
        case MenuTabAimbot:
            if (!aimbotView) {
                aimbotView = [[UIView alloc] initWithFrame:contentFrame];
                aimbotView.backgroundColor = UIColor.clearColor;
                [self buildAimbotViewInto:aimbotView startY:0];
                [contentView addSubview:aimbotView];
            }
            aimbotView.hidden = NO;
            break;
        case MenuTabWeapon:
            if (!weaponView) {
                weaponView = [[UIView alloc] initWithFrame:contentFrame];
                weaponView.backgroundColor = UIColor.clearColor;
                [self buildWeaponViewInto:weaponView startY:0];
                [contentView addSubview:weaponView];
            }
            weaponView.hidden = NO;
            break;
        case MenuTabMisc:
            if (!miscView) {
                miscView = [[UIView alloc] initWithFrame:contentFrame];
                miscView.backgroundColor = UIColor.clearColor;
                [self buildMiscViewInto:miscView startY:0];
                [contentView addSubview:miscView];
            }
            miscView.hidden = NO;
            break;
        case MenuTabSettings:
            if (!settingsView) {
                settingsView = [[UIView alloc] initWithFrame:contentFrame];
                settingsView.backgroundColor = UIColor.clearColor;
                [self buildSettingsViewInto:settingsView startY:0];
                [contentView addSubview:settingsView];
            }
            settingsView.hidden = NO;
            break;
        case MenuTabAccount:
            if (!accountView) {
                accountView = [[UIView alloc] initWithFrame:contentFrame];
                accountView.backgroundColor = UIColor.clearColor;
                [self buildAccountViewInto:accountView startY:0];
                [contentView addSubview:accountView];
            }
            accountView.hidden = NO;
            break;
        case MenuTabVersion:
            if (!versionView) {
                versionView = [[UIView alloc] initWithFrame:contentFrame];
                versionView.backgroundColor = UIColor.clearColor;
                [self buildVersionViewInto:versionView startY:0];
                [contentView addSubview:versionView];
            }
            versionView.hidden = NO;
            break;
    }
}

- (void)handleWarningPress:(UILongPressGestureRecognizer *)gesture {
    if (gesture.state == UIGestureRecognizerStateBegan) {
        UIView *icon = gesture.view;


        UILabel *tooltipLabel = [[UILabel alloc] initWithFrame:CGRectZero];
        tooltipLabel.backgroundColor = [UIColor colorWithRed:1.0 green:0.65 blue:0.1 alpha:1.0];
        tooltipLabel.textColor = UIColor.blackColor;
        tooltipLabel.font = [UIFont systemFontOfSize:11 weight:UIFontWeightSemibold];
        tooltipLabel.textAlignment = NSTextAlignmentCenter;
        tooltipLabel.layer.masksToBounds = YES;
        tooltipLabel.numberOfLines = 0;
        tooltipLabel.text = LocalizedStringObjC(ENCRYPT_NS("Use with caution")); 
        tooltipLabel.alpha = 0.0;
        tooltipLabel.tag = 99999;
        applyDiagonalMaskToView(tooltipLabel, 6);


        UIWindow *mainWindow = icon.window;
        if (!mainWindow) return;
        [mainWindow addSubview:tooltipLabel];


        CGRect iconFrameInWindow = [icon convertRect:icon.bounds toView:mainWindow];
        CGSize textSize = [tooltipLabel sizeThatFits:CGSizeMake(200, CGFLOAT_MAX)];
        CGFloat tooltipWidth = textSize.width + 12;
        CGFloat tooltipHeight = textSize.height + 6;

        tooltipLabel.frame = CGRectMake(
            CGRectGetMidX(iconFrameInWindow) - tooltipWidth / 2,
            CGRectGetMinY(iconFrameInWindow) - tooltipHeight - 4,
            tooltipWidth,
            tooltipHeight
        );

        [UIView animateWithDuration:0.15 animations:^{
            tooltipLabel.alpha = 1.0;
        }];
    } else if (gesture.state == UIGestureRecognizerStateEnded ||
               gesture.state == UIGestureRecognizerStateCancelled ||
               gesture.state == UIGestureRecognizerStateFailed) {
        UIView *icon = gesture.view;
        UIWindow *mainWindow = icon.window;
        if (!mainWindow) return;

        UIView *tooltipLabel = [mainWindow viewWithTag:99999];
        if (tooltipLabel) {
            [UIView animateWithDuration:0.15 animations:^{
                tooltipLabel.alpha = 0.0;
            } completion:^(BOOL finished) {
                [tooltipLabel removeFromSuperview];
            }];
        }
    }
}

- (void)addSectionHeaderTo:(UIView *)parent
                       atY:(CGFloat *)currentY
                  withText:(NSString *)text {
    UIFont *headerFont = fontSemiBold ? [fontSemiBold fontWithSize:11] : [UIFont systemFontOfSize:11 weight:UIFontWeightSemibold];
    UILabel *headerLabel = [[UILabel alloc] initWithFrame:CGRectMake(0, *currentY, parent.bounds.size.width, 18)];
    headerLabel.font = headerFont;
    headerLabel.textColor = flkSub();
    headerLabel.text = [text uppercaseString];
    [parent addSubview:headerLabel];
    *currentY += 24;
}

- (void)addCheckboxTo:(UIView *)parent
                 atY:(CGFloat *)currentY
            withText:(NSString *)text
          enabledRef:(BOOL *)enabledRef
           isWarning:(BOOL)isWarning {

    CGFloat rowHeight = 42;
    CGFloat switchWidth = 42;
    CGFloat switchHeight = 26;
    CGFloat knobSize = 20;

    UIView *row = [[UIView alloc] initWithFrame:CGRectMake(0, *currentY, parent.bounds.size.width, rowHeight)];
    row.backgroundColor = UIColor.clearColor;
    [parent addSubview:row];

    CGFloat rowWidth = row.bounds.size.width;
    CGFloat labelX = 0;
    CGFloat warningReserve = 0;

    if (isWarning && iconWarning) {
        UIImageView *warningIcon = [[UIImageView alloc] initWithImage:[iconWarning imageWithRenderingMode:UIImageRenderingModeAlwaysTemplate]];
        warningIcon.tintColor = [UIColor colorWithRed:1.0 green:0.65 blue:0.1 alpha:1.0];
        warningIcon.frame = CGRectMake(0, (rowHeight - 16) / 2, 16, 16);
        warningIcon.contentMode = UIViewContentModeScaleAspectFit;
        warningIcon.tag = 9002;
        warningIcon.userInteractionEnabled = YES;
        [row addSubview:warningIcon];

        UILongPressGestureRecognizer *lp = [[UILongPressGestureRecognizer alloc] initWithTarget:self action:@selector(handleWarningPress:)];
        lp.minimumPressDuration = 0.2;
        [warningIcon addGestureRecognizer:lp];

        labelX = 22;
        warningReserve = 22;
    }

    UILabel *rowLabel = [[UILabel alloc] initWithFrame:CGRectMake(labelX, 0, rowWidth - switchWidth - 24 - warningReserve, rowHeight)];
    rowLabel.text = text;
    rowLabel.textColor = flkText();
    rowLabel.font = fontRegular ?: [UIFont systemFontOfSize:14];
    [row addSubview:rowLabel];

    UIView *track = [[UIView alloc] initWithFrame:CGRectMake(rowWidth - switchWidth, (rowHeight - switchHeight) / 2, switchWidth, switchHeight)];
    track.backgroundColor = *enabledRef ? self.panelAccentColor : flkTrack();
    track.layer.cornerRadius = switchHeight / 2;
    track.userInteractionEnabled = NO;
    [row addSubview:track];

    UIView *knob = [[UIView alloc] initWithFrame:CGRectMake(*enabledRef ? (switchWidth - knobSize - 3) : 3, 3, knobSize, knobSize)];
    knob.backgroundColor = flkText();
    knob.layer.cornerRadius = knobSize / 2;
    knob.userInteractionEnabled = NO;
    [track addSubview:knob];

    UIButton *toggle = [UIButton buttonWithType:UIButtonTypeCustom];
    toggle.frame = CGRectMake(rowWidth - switchWidth - 8, 0, switchWidth + 16, rowHeight);
    toggle.backgroundColor = UIColor.clearColor;
    [toggle addAction:[UIAction actionWithHandler:^(__kindof UIAction * _Nonnull action) {
        BOOL newValue = !(*enabledRef);

        if (enabledRef == &StreamerMode) {
            SetStreamerMode(newValue);
        } else {
            *enabledRef = newValue;
        }

        [UIView animateWithDuration:0.2 animations:^{
            track.backgroundColor = newValue ? self.panelAccentColor : flkTrack();
            knob.frame = CGRectMake(newValue ? (switchWidth - knobSize - 3) : 3, 3, knobSize, knobSize);
        }];
    }] forControlEvents:UIControlEventTouchUpInside];
    [row addSubview:toggle];

    UIView *line = [[UIView alloc] initWithFrame:CGRectMake(0, rowHeight - 0.5, rowWidth, 0.5)];
    line.backgroundColor = flkLine();
    line.userInteractionEnabled = NO;
    [row addSubview:line];

    *currentY += rowHeight;
}

- (void)addActionButtonTo:(UIView *)parent
                      atY:(CGFloat *)currentY
                 withIcon:(UIImage *)icon
                 iconTint:(UIColor *)iconTint
                     text:(NSString *)text
              actionBlock:(void (^)(void))action {

    CGFloat height = 40;
    CGFloat width = parent.bounds.size.width;

    UIView *button = [[UIView alloc] initWithFrame:CGRectMake(0, *currentY, width, height)];
    button.backgroundColor = flkCard();
    button.layer.cornerRadius = 10;
    button.clipsToBounds = YES;
    [parent addSubview:button];

    CGFloat iconSize = 16;
    if (icon) {
        UIImageView *iconView = [[UIImageView alloc] initWithImage:[icon imageWithRenderingMode:UIImageRenderingModeAlwaysTemplate]];
        iconView.tintColor = iconTint ?: self.panelAccentColor;
        iconView.frame = CGRectMake(12, (height - iconSize) / 2, iconSize, iconSize);
        iconView.contentMode = UIViewContentModeScaleAspectFit;
        [button addSubview:iconView];
    }

    UILabel *buttonLabel = [[UILabel alloc] initWithFrame:CGRectMake(12 + iconSize + 8, 0, width - (12 + iconSize + 8 + 32), height)];
    buttonLabel.text = text;
    buttonLabel.textColor = flkText();
    buttonLabel.font = fontRegular ?: [UIFont systemFontOfSize:14];
    [button addSubview:buttonLabel];

    UIButton *tapBtn = [[UIButton alloc] initWithFrame:button.bounds];
    tapBtn.backgroundColor = UIColor.clearColor;

    [tapBtn addAction:[UIAction actionWithHandler:^(__kindof UIAction * _Nonnull _) {

        [UIView animateWithDuration:0.15 delay:0 usingSpringWithDamping:0.6 initialSpringVelocity:0.8 options:0 animations:^{
            button.transform = CGAffineTransformMakeScale(0.96, 0.96);
        } completion:^(BOOL finished) {
            [UIView animateWithDuration:0.3 delay:0 usingSpringWithDamping:0.4 initialSpringVelocity:0.5 options:0 animations:^{
                button.transform = CGAffineTransformIdentity;
            } completion:nil];
        }];

        if (action) action();

        CGFloat badgeSize = 20;
        UIView *successBadge = [[UIView alloc] initWithFrame:CGRectMake(button.bounds.size.width - badgeSize - 10,
                                                                         (height - badgeSize) / 2,
                                                                         badgeSize, badgeSize)];
        successBadge.backgroundColor = [UIColor colorWithRed:0.2 green:0.7 blue:0.3 alpha:1.0];
        successBadge.layer.cornerRadius = badgeSize / 2;
        successBadge.clipsToBounds = YES;
        successBadge.alpha = 0.0;
        successBadge.transform = CGAffineTransformMakeScale(0.6, 0.6);

        UIImageView *checkIcon = [[UIImageView alloc] initWithImage:[iconCheck imageWithRenderingMode:UIImageRenderingModeAlwaysTemplate]];
        checkIcon.tintColor = UIColor.whiteColor;
        checkIcon.frame = CGRectMake(3, 3, badgeSize - 6, badgeSize - 6);
        checkIcon.contentMode = UIViewContentModeScaleAspectFit;
        [successBadge addSubview:checkIcon];

        [button addSubview:successBadge];

        [UIView animateWithDuration:0.25 delay:0 usingSpringWithDamping:0.5 initialSpringVelocity:0.8 options:0 animations:^{
            successBadge.alpha = 1.0;
            successBadge.transform = CGAffineTransformIdentity;
        } completion:nil];

        dispatch_after(dispatch_time(DISPATCH_TIME_NOW, (int64_t)(1.5 * NSEC_PER_SEC)), dispatch_get_main_queue(), ^{
            [UIView animateWithDuration:0.25 animations:^{
                successBadge.alpha = 0.0;
                successBadge.transform = CGAffineTransformMakeScale(0.8, 0.8);
            } completion:^(BOOL finished) {
                [successBadge removeFromSuperview];
            }];
        });

    }] forControlEvents:UIControlEventTouchUpInside];

    [button addSubview:tapBtn];

    *currentY += height + 8;
}

- (void)addSliderTo:(UIView *)parent
               atY:(CGFloat *)currentY
          withText:(NSString *)text
         valueRef:(float *)valueRef
               min:(float)min
               max:(float)max
          onChange:(void (^)(float newValue))onChange {

    CGFloat sliderWidth = parent.bounds.size.width;
    CGFloat sliderHeight = 34;
    CGFloat thumbRadius = 8.0;
    CGFloat trackHeight = 4.0;

    UILabel *sliderLabel = [[UILabel alloc] initWithFrame:CGRectMake(0, *currentY, sliderWidth, 20)];
    sliderLabel.font = fontRegular ?: [UIFont systemFontOfSize:14];
    sliderLabel.textColor = flkText();
    [parent addSubview:sliderLabel];
    *currentY += 22;

    UIView *sliderContainer = [[UIView alloc] initWithFrame:CGRectMake(0, *currentY, sliderWidth, sliderHeight)];
    sliderContainer.backgroundColor = UIColor.clearColor;
    [parent addSubview:sliderContainer];

    UIView *track = [[UIView alloc] initWithFrame:CGRectMake(thumbRadius, sliderHeight / 2 - trackHeight / 2, sliderWidth - thumbRadius * 2, trackHeight)];
    track.backgroundColor = flkTrack();
    track.layer.cornerRadius = trackHeight / 2;
    [sliderContainer addSubview:track];

    UIView *fill = [[UIView alloc] initWithFrame:CGRectMake(track.frame.origin.x, track.frame.origin.y, 0, trackHeight)];
    fill.backgroundColor = self.panelAccentColor;
    fill.layer.cornerRadius = trackHeight / 2;
    [sliderContainer addSubview:fill];

    UIView *thumb = [[UIView alloc] initWithFrame:CGRectMake(0, 0, thumbRadius * 2, thumbRadius * 2)];
    thumb.backgroundColor = UIColor.whiteColor;
    thumb.layer.cornerRadius = thumbRadius;
    thumb.tag = 7001;
    [sliderContainer addSubview:thumb];

    void (^updateSlider)(float, BOOL) = ^(float value, BOOL animated) {
        float percent = (value - min) / (max - min);
        if (percent < 0) percent = 0;
        if (percent > 1) percent = 1;
        CGFloat x = track.frame.origin.x + percent * track.frame.size.width;

        void (^applyChanges)(void) = ^{
            thumb.center = CGPointMake(x, sliderHeight / 2);
            CGFloat fillWidth = x - track.frame.origin.x;
            if (fillWidth < 0) fillWidth = 0;
            fill.frame = CGRectMake(track.frame.origin.x, track.frame.origin.y, fillWidth, trackHeight);
        };

        if (animated) {
            [UIView animateWithDuration:0.2 animations:applyChanges];
        } else {
            applyChanges();
        }

        NSString *newLabel = [NSString stringWithFormat:@"%@ %.1f×", text, value];
        NSMutableAttributedString *newAttr = [[NSMutableAttributedString alloc] initWithString:newLabel];
        NSRange r = [newLabel rangeOfString:[NSString stringWithFormat:@"%.1f×", value]];
        if (r.location != NSNotFound) {
            [newAttr addAttribute:NSForegroundColorAttributeName
                            value:self.panelAccentColor
                            range:r];
        }
        sliderLabel.attributedText = newAttr;
    };

    updateSlider(*valueRef, NO);

    UIPanGestureRecognizer *pan = [[UIPanGestureRecognizer alloc] init];
    pan.cancelsTouchesInView = NO;
    [thumb addGestureRecognizer:pan];

    SEL sel_addBlock = sel_registerName("addTargetBlock:");
    SEL sel_handle = sel_registerName("_handleBlock:");

    static dispatch_once_t once;
    dispatch_once(&once, ^{
        IMP imp_addBlock = imp_implementationWithBlock(^void(id self, void (^block)(UIGestureRecognizer *)) {
            objc_setAssociatedObject(self, "block", block, OBJC_ASSOCIATION_COPY_NONATOMIC);
            ((void (*)(id, SEL, id, SEL))objc_msgSend)(self, sel_registerName("addTarget:action:"), self, sel_handle);
        });

        IMP imp_handle = imp_implementationWithBlock(^void(id self, UIGestureRecognizer *gesture) {
            void (^block)(UIGestureRecognizer *) = objc_getAssociatedObject(self, "block");
            if (block) block(gesture);
        });

        class_addMethod([UIGestureRecognizer class], sel_addBlock, imp_addBlock, "v@:@");
        class_addMethod([UIGestureRecognizer class], sel_handle, imp_handle, "v@:@");
    });

    ((void (*)(id, SEL, id))objc_msgSend)(pan, sel_addBlock, ^(UIGestureRecognizer *gesture) {
        CGPoint location = [gesture locationInView:sliderContainer];
        float percent = (location.x - track.frame.origin.x) / track.frame.size.width;
        percent = fminf(fmaxf(percent, 0.0), 1.0);
        float newValue = roundf((min + percent * (max - min)) * 10.0f) / 10.0f;
        *valueRef = newValue;
        updateSlider(newValue, YES);
        if (onChange) onChange(newValue);
    });

    *currentY += sliderHeight + 4;
}

- (void)addComboBoxTo:(UIView *)parent
                 atY:(CGFloat *)currentY
           withTitle:(NSString *)title
             options:(NSArray<NSString *> *)options
       selectedIndex:(int *)selectedIndex
          hasWarning:(NSArray<NSNumber *> *)warnings
              action:(void (^)(int newIndex))onSelect {

    CGFloat padding = 0, rowHeight = 38, spacing = 4, titleHeight = 18;
    CGFloat width = parent.bounds.size.width;

    UILabel *titleLabel = [[UILabel alloc] initWithFrame:CGRectMake(padding, *currentY, width, titleHeight)];
    titleLabel.text = title;
    titleLabel.textColor = flkSub();
    titleLabel.font = fontRegular ? [fontRegular fontWithSize:12] : [UIFont systemFontOfSize:12];
    [parent addSubview:titleLabel];
    *currentY += titleHeight + spacing;

    UIView *container = [[UIView alloc] initWithFrame:CGRectMake(padding, *currentY, width, rowHeight)];
    container.backgroundColor = flkCard();
    container.layer.cornerRadius = 9;
    container.clipsToBounds = YES;
    [parent addSubview:container];

    BOOL hasWarn = [warnings[*selectedIndex] boolValue];
    CGFloat iconSize = 16;
    CGFloat iconPadding = 10;
    CGFloat labelStartX = hasWarn ? (iconPadding + iconSize + 6) : 12;

    UIImageView *warnIcon = nil;
    if (hasWarn) {
        UIImage *iconImage = [iconWarning imageWithRenderingMode:UIImageRenderingModeAlwaysTemplate];
        warnIcon = [[UIImageView alloc] initWithImage:iconImage];
        warnIcon.tintColor = [UIColor colorWithRed:1.0 green:0.65 blue:0.1 alpha:1.0];
        warnIcon.frame = CGRectMake(iconPadding, (rowHeight - iconSize) / 2, iconSize, iconSize);
        warnIcon.tag = 9002;
        warnIcon.userInteractionEnabled = YES;
        [container addSubview:warnIcon];

        UILongPressGestureRecognizer *longPress = [[UILongPressGestureRecognizer alloc] initWithTarget:self action:@selector(handleWarningPress:)];
        [warnIcon addGestureRecognizer:longPress];
    }

    UILabel *comboLabel = [[UILabel alloc] initWithFrame:CGRectMake(labelStartX, 0, width - labelStartX - 36, rowHeight)];
    comboLabel.text = options[*selectedIndex];
    comboLabel.textColor = flkText();
    comboLabel.font = fontRegular ?: [UIFont systemFontOfSize:14];
    comboLabel.tag = 9001;
    comboLabel.userInteractionEnabled = NO;
    [container addSubview:comboLabel];

    UIImageView *arrowIcon = [[UIImageView alloc] initWithImage:[arrowDown imageWithRenderingMode:UIImageRenderingModeAlwaysTemplate]];
    arrowIcon.tintColor = self.panelAccentColor;
    arrowIcon.frame = CGRectMake(width - 26, (rowHeight - 16) / 2, 16, 16);
    arrowIcon.contentMode = UIViewContentModeScaleAspectFit;
    arrowIcon.tag = 9003;
    arrowIcon.userInteractionEnabled = NO;
    [container addSubview:arrowIcon];

    _a9DkPq7LsTv0 *overlay = [[_a9DkPq7LsTv0 alloc] initWithFrame:self.view.bounds];
    overlay.backgroundColor = UIColor.clearColor;
    overlay.userInteractionEnabled = YES;
    overlay.layer.zPosition = 15000;
    overlay.hidden = YES;
    overlay.tag = 100000;
    [self.view addSubview:overlay];

    UIView *header = [contentView viewWithTag:9999];
    if (header) {
        overlay._xR3mZ28JqU1o = @[header, container];
    } else {
        overlay._xR3mZ28JqU1o = @[container];
    }

    CGFloat itemHeight = 36;
    CGFloat dropdownHeight = options.count * itemHeight;
    CGFloat maxVisibleHeight = 4 * itemHeight;
    __block BOOL dropdownShouldOpenUp = NO;

    UIScrollView *scrollView = [[UIScrollView alloc] initWithFrame:CGRectZero];
    scrollView.backgroundColor = flkCard();
    scrollView.scrollEnabled = YES;
    scrollView.alwaysBounceVertical = YES;
    scrollView.showsVerticalScrollIndicator = YES;
    scrollView.contentSize = CGSizeMake(width, dropdownHeight);
    scrollView.clipsToBounds = NO;

    NSMutableArray<UIButton *> *itemButtons = [NSMutableArray array];

    for (int i = 0; i < (int)options.count; i++) {
        UIButton *item = [[UIButton alloc] initWithFrame:CGRectMake(0, i * itemHeight, width, itemHeight)];
        [item setTitle:options[i] forState:UIControlStateNormal];
        [item setTitleColor:flkText() forState:UIControlStateNormal];
        item.titleLabel.font = fontRegular ?: [UIFont systemFontOfSize:14];
        item.contentHorizontalAlignment = UIControlContentHorizontalAlignmentLeft;
        item.titleEdgeInsets = UIEdgeInsetsMake(0, 12, 0, 0);
        item.backgroundColor = [UIColor clearColor];

        if ([warnings[i] boolValue]) {
            UIImageView *wIcon = [[UIImageView alloc] initWithImage:[iconWarning imageWithRenderingMode:UIImageRenderingModeAlwaysTemplate]];
            wIcon.tintColor = [UIColor colorWithRed:1.0 green:0.65 blue:0.1 alpha:1.0];
            wIcon.frame = CGRectMake(10, (itemHeight - 16) / 2, 16, 16);
            wIcon.contentMode = UIViewContentModeScaleAspectFit;
            [item addSubview:wIcon];

            item.titleEdgeInsets = UIEdgeInsetsMake(0, 10 + 16 + 6, 0, 0);

            UILongPressGestureRecognizer *press = [[UILongPressGestureRecognizer alloc] initWithTarget:self action:@selector(handleWarningPress:)];
            [wIcon addGestureRecognizer:press];
            wIcon.userInteractionEnabled = YES;
        }

        [item addTarget:self action:@selector(_comboItemTouchDown:) forControlEvents:UIControlEventTouchDown];
        [item addTarget:self action:@selector(_comboItemTouchUp:) forControlEvents:UIControlEventTouchUpInside];
        [item addTarget:self action:@selector(_comboItemTouchUp:) forControlEvents:UIControlEventTouchUpOutside];

        [scrollView addSubview:item];
        [itemButtons addObject:item];

        if (i < (int)options.count - 1) {
            UIView *divider = [[UIView alloc] initWithFrame:CGRectMake(12, (i + 1) * itemHeight - 0.5, width - 24, 0.5)];
            divider.backgroundColor = flkLine();
            [scrollView addSubview:divider];
        }
    }

    UIView *scrollContainer = [[UIView alloc] initWithFrame:CGRectZero];
    scrollContainer.clipsToBounds = YES;
    scrollContainer.layer.cornerRadius = 9;
    scrollContainer.backgroundColor = scrollView.backgroundColor;
    scrollContainer.alpha = 0.0;
    [scrollContainer addSubview:scrollView];
    [overlay addSubview:scrollContainer];

    __weak UIView *weakScrollContainer = scrollContainer;

    for (int i = 0; i < (int)itemButtons.count; i++) {
        UIButton *item = itemButtons[i];
        [item addAction:[UIAction actionWithHandler:^(__kindof UIAction * _Nonnull action) {
            *selectedIndex = i;
            comboLabel.text = options[i];
            BOOL hasNewWarn = [warnings[i] boolValue];

            UIImageView *existingWarn = [container viewWithTag:9002];
            if (existingWarn) {
                [existingWarn removeFromSuperview];
            }

            if (hasNewWarn) {
                UIImage *iconImage = [iconWarning imageWithRenderingMode:UIImageRenderingModeAlwaysTemplate];
                UIImageView *newWarn = [[UIImageView alloc] initWithImage:iconImage];
                newWarn.tintColor = [UIColor colorWithRed:1.0 green:0.65 blue:0.1 alpha:1.0];
                newWarn.frame = CGRectMake(10, (rowHeight - 16) / 2, 16, 16);
                newWarn.tag = 9002;
                newWarn.userInteractionEnabled = YES;
                [container addSubview:newWarn];

                UILongPressGestureRecognizer *press = [[UILongPressGestureRecognizer alloc] initWithTarget:self action:@selector(handleWarningPress:)];
                [newWarn addGestureRecognizer:press];
            }

            CGFloat newLabelStartX = hasNewWarn ? (10 + 16 + 6) : 12;
            comboLabel.frame = CGRectMake(newLabelStartX, 0, width - newLabelStartX - 36, rowHeight);

            if (onSelect) onSelect(i);

            [UIView animateWithDuration:0.25 animations:^{
                weakScrollContainer.alpha = 0.0;
                arrowIcon.transform = CGAffineTransformIdentity;
            } completion:^(BOOL finished) {
                overlay.hidden = YES;
            }];
        }] forControlEvents:UIControlEventTouchUpInside];
    }

    UITapGestureRecognizer *closeTap = [[UITapGestureRecognizer alloc] initWithTarget:self action:@selector(closeOpenComboFromTap:)];
    closeTap.delegate = self;
    [overlay addGestureRecognizer:closeTap];
    overlay.accessibilityElements = @[container, scrollContainer];

    __block BOOL isAnimatingDropdown = NO;

    UIButton *tapBtn = [[UIButton alloc] initWithFrame:container.bounds];
    tapBtn.backgroundColor = UIColor.clearColor;

    [tapBtn addAction:[UIAction actionWithHandler:^(__kindof UIAction * _Nonnull action) {
        if (isAnimatingDropdown) return;

        BOOL isOpen = scrollContainer.alpha > 0.1;
        if (isOpen) {
            isAnimatingDropdown = YES;
            [UIView animateWithDuration:0.25 animations:^{
                scrollContainer.alpha = 0.0;
                arrowIcon.transform = CGAffineTransformIdentity;
            } completion:^(BOOL finished) {
                overlay.hidden = YES;
                isAnimatingDropdown = NO;
            }];
        } else {
            for (UIView *v in self.view.subviews) {
                if (v.tag == 100000 && v != overlay) v.hidden = YES;
            }

            CGRect containerInWindow = [container convertRect:container.bounds toView:nil];
            CGFloat screenHeight = UIScreen.mainScreen.bounds.size.height;
            dropdownShouldOpenUp = CGRectGetMaxY(containerInWindow) + rowHeight + spacing + MIN(dropdownHeight, maxVisibleHeight) > screenHeight;

            CGFloat dropdownY = dropdownShouldOpenUp
                ? containerInWindow.origin.y - MIN(dropdownHeight, maxVisibleHeight) - spacing
                : containerInWindow.origin.y + rowHeight + spacing;

            CGFloat visibleHeight = MIN(dropdownHeight, maxVisibleHeight);
            scrollContainer.frame = CGRectMake(containerInWindow.origin.x, dropdownY, width, visibleHeight);
            scrollView.frame = CGRectMake(0, 0, width, visibleHeight);
            overlay.hidden = NO;
            scrollContainer.userInteractionEnabled = NO;
            isAnimatingDropdown = YES;

            [UIView animateWithDuration:0.25 animations:^{
                scrollContainer.alpha = 1.0;
                arrowIcon.transform = CGAffineTransformMakeRotation(M_PI);
            } completion:^(BOOL finished) {
                scrollContainer.userInteractionEnabled = YES;
                isAnimatingDropdown = NO;
            }];
        }
    }] forControlEvents:UIControlEventTouchUpInside];
    [container addSubview:tapBtn];

    *currentY += rowHeight + 6;
}

void CloseActiveComboBoxIfAny(UIView *rootView) {
    for (UIView *sub in rootView.subviews) {
        if (sub.tag == 100000) {
            [sub removeFromSuperview];
        }
    }
}

- (void)_comboItemTouchDown:(UIButton *)btn {
    UIView *highlight = [btn viewWithTag:888];
    if (highlight) highlight.hidden = NO;
}

- (void)_comboItemTouchUp:(UIButton *)btn {
    UIView *highlight = [btn viewWithTag:888];
    if (highlight) highlight.hidden = YES;
}

- (void)closeOpenComboFromTap:(UITapGestureRecognizer *)tap {
    UIView *overlay = tap.view;
    NSArray *refs = overlay.accessibilityElements;
    if (refs.count < 2) return;

    UIView *comboContainer = refs[0];
    UIView *scrollContainer = refs[1];
    
    CGPoint location = [tap locationInView:self.view];

    if (![comboContainer pointInside:[self.view convertPoint:location toView:comboContainer] withEvent:nil] &&
        ![scrollContainer pointInside:[self.view convertPoint:location toView:scrollContainer] withEvent:nil]) {

        [UIView animateWithDuration:0.25 animations:^{
            scrollContainer.alpha = 0.0;
            scrollContainer.transform = CGAffineTransformIdentity;
        } completion:^(BOOL finished) {
            overlay.hidden = YES;
        }];

        UIImageView *arrow = [comboContainer viewWithTag:9003];
        if (arrow) arrow.transform = CGAffineTransformIdentity;
    }
}

- (UIColor *)getPanelAccentColor {
    return self.panelAccentColor;
}

- (void)buildAimbotViewInto:(UIView *)parent startY:(CGFloat)startY {
    UIScrollView *scroll = [[UIScrollView alloc] initWithFrame:CGRectMake(0, startY, parent.bounds.size.width, parent.bounds.size.height - startY)];
    scroll.backgroundColor = UIColor.clearColor;
    scroll.showsVerticalScrollIndicator = NO;
    [parent addSubview:scroll];

    UIView *container = [[UIView alloc] initWithFrame:CGRectMake(18, 0, parent.bounds.size.width - 36, 1)];
    container.backgroundColor = UIColor.clearColor;
    [scroll addSubview:container];

    CGFloat y = 0;

    struct {
        NSString *key;
        BOOL *ref;
    } checkboxSettings[] = {
        { ENCRYPT_NS("Aimbot"), &Aimbot },
        { ENCRYPT_NS("Show FOV Circle"), &Fov },
        { ENCRYPT_NS("Ignore Bots"), &IgnoreBots },
        { ENCRYPT_NS("Ignore Knocked"), &IgnoreKnocked },
        { ENCRYPT_NS("Only Visible"), &OnlyVisibleEnemies }
    };

    for (int i = 0; i < sizeof(checkboxSettings) / sizeof(checkboxSettings[0]); i++) {
        [self addCheckboxTo:container
                       atY:&y
                  withText:LocalizedStringObjC(checkboxSettings[i].key)
                enabledRef:checkboxSettings[i].ref
                 isWarning:NO];
    }

    y += 8;
    [self addSectionHeaderTo:container atY:&y withText:LocalizedStringObjC(ENCRYPT_NS("Targeting"))];

    struct {
        NSString *title;
        NSString *options[4];
        int optionCount;
        int *ref;
    } comboBoxes[] = {
        { ENCRYPT_NS("Aim Mode"),     { ENCRYPT_NS("Closest to Player"), ENCRYPT_NS("Closest to Crosshair") }, 2, &AimMode },
        { ENCRYPT_NS("Target Bone"),  { ENCRYPT_NS("Head"), ENCRYPT_NS("Neck"), ENCRYPT_NS("Chest") }, 3, &AimTarget },
        { ENCRYPT_NS("Aim Trigger"),  { ENCRYPT_NS("Always"), ENCRYPT_NS("Only When Shooting"), ENCRYPT_NS("Only When Aiming") }, 3, &AimWhen }
    };

    for (int i = 0; i < sizeof(comboBoxes) / sizeof(comboBoxes[0]); i++) {
        NSMutableArray *localizedOptions = [NSMutableArray array];
        for (int j = 0; j < comboBoxes[i].optionCount; j++) {
            [localizedOptions addObject:LocalizedStringObjC(comboBoxes[i].options[j])];
        }

        NSMutableArray<NSNumber *> *warnings = [NSMutableArray array];
        for (int j = 0; j < comboBoxes[i].optionCount; j++) {
            if (i == 1 && j == 0) {
                [warnings addObject:@1];
            } else {
                [warnings addObject:@0];
            }
        }

        int *ref = comboBoxes[i].ref;

        [self addComboBoxTo:container
                       atY:&y
                 withTitle:LocalizedStringObjC(comboBoxes[i].title)
                   options:localizedOptions
             selectedIndex:ref
                hasWarning:warnings
                    action:^(int newIndex) {
                        *ref = newIndex;
                    }];

        y += 6;
    }

    y += 4;
    [self addSectionHeaderTo:container atY:&y withText:LocalizedStringObjC(ENCRYPT_NS("Aim Assist"))];

    struct {
        NSString *key;
        float *ref;
        float min;
        float max;
    } sliders[] = {
        { ENCRYPT_NS("FOV"), &AimbotFOV, 1.0f, 360.0f },
        { ENCRYPT_NS("Aim Speed"), &AimSpeed, 0.05f, 1.0f }
    };

    for (int i = 0; i < sizeof(sliders) / sizeof(sliders[0]); i++) {
        [self addSliderTo:container
                     atY:&y
                withText:LocalizedStringObjC(sliders[i].key)
               valueRef:sliders[i].ref
                    min:sliders[i].min
                    max:sliders[i].max
                onChange:nil];
    }

    container.frame = CGRectMake(18, 0, parent.bounds.size.width - 36, y);
    scroll.contentSize = CGSizeMake(parent.bounds.size.width, y + 10);
}

- (void)buildVisualsViewInto:(UIView *)parent startY:(CGFloat)startY {
    UIScrollView *scroll = [[UIScrollView alloc] initWithFrame:CGRectMake(0, startY, parent.bounds.size.width, parent.bounds.size.height - startY)];
    scroll.backgroundColor = UIColor.clearColor;
    scroll.showsVerticalScrollIndicator = NO;
    [parent addSubview:scroll];

    UIView *container = [[UIView alloc] initWithFrame:CGRectMake(18, 0, parent.bounds.size.width - 36, 1)];
    container.backgroundColor = UIColor.clearColor;
    [scroll addSubview:container];

    CGFloat y = 0;

    [self addCheckboxTo:container atY:&y withText:LocalizedStringObjC(ENCRYPT_NS("ESP Enable")) enabledRef:&enableESP isWarning:NO];

    y += 10;
    [self addSectionHeaderTo:container atY:&y withText:@"Draw"];
    [self addCheckboxTo:container atY:&y withText:LocalizedStringObjC(ENCRYPT_NS("ESP Boxes")) enabledRef:&ESPBox isWarning:NO];
    [self addCheckboxTo:container atY:&y withText:LocalizedStringObjC(ENCRYPT_NS("ESP Lines")) enabledRef:&ESPLine isWarning:NO];
    [self addCheckboxTo:container atY:&y withText:LocalizedStringObjC(ENCRYPT_NS("ESP Name")) enabledRef:&ESPName isWarning:NO];
    [self addCheckboxTo:container atY:&y withText:LocalizedStringObjC(ENCRYPT_NS("ESP Distance")) enabledRef:&ESPDistance isWarning:NO];
    [self addCheckboxTo:container atY:&y withText:LocalizedStringObjC(ENCRYPT_NS("ESP Health")) enabledRef:&ESPHealth isWarning:NO];
    [self addCheckboxTo:container atY:&y withText:LocalizedStringObjC(ENCRYPT_NS("ESP Skeleton")) enabledRef:&ESPSkeleton isWarning:NO];

    container.frame = CGRectMake(18, 0, parent.bounds.size.width - 36, y);
    scroll.contentSize = CGSizeMake(parent.bounds.size.width, y + 10);
}

- (void)buildWeaponViewInto:(UIView *)parent startY:(CGFloat)startY {
    UIScrollView *scroll = [[UIScrollView alloc] initWithFrame:CGRectMake(0, startY, parent.bounds.size.width, parent.bounds.size.height - startY)];
    scroll.backgroundColor = UIColor.clearColor;
    scroll.showsVerticalScrollIndicator = NO;
    [parent addSubview:scroll];

    UIView *container = [[UIView alloc] initWithFrame:CGRectMake(18, 0, parent.bounds.size.width - 36, 1)];
    container.backgroundColor = UIColor.clearColor;
    [scroll addSubview:container];

    CGFloat y = 0;
    [self addCheckboxTo:container atY:&y withText:LocalizedStringObjC(ENCRYPT_NS("Fast Weapon Swap")) enabledRef:&swapweapon isWarning:NO];

    y += 12;
    UILabel *note = [[UILabel alloc] initWithFrame:CGRectMake(0, y, container.bounds.size.width, 60)];
    note.text = @"No Recoil: unavailable in this OB56 build.";
    note.numberOfLines = 0;
    note.font = fontRegular ?: [UIFont systemFontOfSize:12];
    note.textColor = flkSub();
    [container addSubview:note];

    container.frame = CGRectMake(18, 0, parent.bounds.size.width - 36, y + 70);
    scroll.contentSize = CGSizeMake(parent.bounds.size.width, y + 80);
}

- (void)buildMiscViewInto:(UIView *)parent startY:(CGFloat)startY {
    UIScrollView *scroll = [[UIScrollView alloc] initWithFrame:CGRectMake(0, startY, parent.bounds.size.width, parent.bounds.size.height - startY)];
    scroll.backgroundColor = UIColor.clearColor;
    scroll.showsVerticalScrollIndicator = NO;
    [parent addSubview:scroll];

    UIView *container = [[UIView alloc] initWithFrame:CGRectMake(18, 0, parent.bounds.size.width - 36, 1)];
    container.backgroundColor = UIColor.clearColor;
    [scroll addSubview:container];

    CGFloat y = 0;
    [self addActionButtonTo:container
                       atY:&y
                  withIcon:iconRestore
                  iconTint:self.panelAccentColor
                      text:@"Reset Guest"
               actionBlock:^{ PanelPresentGuestReset(self); }];

    y += 12;
    UILabel *note = [[UILabel alloc] initWithFrame:CGRectMake(0, y, container.bounds.size.width, 60)];
    note.text = @"Force 120 FPS: unavailable in this OB56 build.";
    note.numberOfLines = 0;
    note.font = fontRegular ?: [UIFont systemFontOfSize:12];
    note.textColor = flkSub();
    [container addSubview:note];

    container.frame = CGRectMake(18, 0, parent.bounds.size.width - 36, y + 70);
    scroll.contentSize = CGSizeMake(parent.bounds.size.width, y + 80);
}

- (void)buildSettingsViewInto:(UIView *)parent startY:(CGFloat)startY {
    __weak __typeof__(self) weakSelfOutside = self;

    UIScrollView *scroll = [[UIScrollView alloc] initWithFrame:CGRectMake(0, startY, parent.bounds.size.width, parent.bounds.size.height - startY)];
    scroll.backgroundColor = UIColor.clearColor;
    scroll.showsVerticalScrollIndicator = NO;
    [parent addSubview:scroll];

    UIView *container = [[UIView alloc] initWithFrame:CGRectMake(18, 0, parent.bounds.size.width - 36, 1)];
    container.backgroundColor = UIColor.clearColor;
    [scroll addSubview:container];

    CGFloat y = 0;

    [self addCheckboxTo:container atY:&y withText:LocalizedStringObjC(ENCRYPT_NS("Streamproof")) enabledRef:&StreamerMode isWarning:NO];

    NSArray *localizedLangs = @[
        LocalizedStringObjC(ENCRYPT_NS("English")),
        LocalizedStringObjC(ENCRYPT_NS("Portuguese")),
        LocalizedStringObjC(ENCRYPT_NS("Vietnamese")),
        LocalizedStringObjC(ENCRYPT_NS("Spanish"))
    ];

    [self addComboBoxTo:container
                   atY:&y
             withTitle:LocalizedStringObjC(ENCRYPT_NS("Language"))
               options:localizedLangs
         selectedIndex:(int *)&currentLanguage
           hasWarning:@[@0, @0, @0, @0]
                action:^(int newIndex) {
                    currentLanguage = (AppLanguage)newIndex;
                    __strong __typeof__(weakSelfOutside) ss = weakSelfOutside;
                    if (ss) {
                        CloseActiveComboBoxIfAny(ss.view);
                        headerNeedsLanguageRefresh = YES;
                        [ss reloadAllViews];
                    }
                }];

    NSArray<NSString *> *colorNames = [self localizedColorNames];
    NSMutableArray<NSNumber *> *colorWarnings = [NSMutableArray array];
    for (NSUInteger i = 0; i < colorNames.count; i++) [colorWarnings addObject:@0];

    [self addComboBoxTo:container
                   atY:&y
             withTitle:LocalizedStringObjC(ENCRYPT_NS("Theme Color"))
               options:colorNames
         selectedIndex:&selectedColorIndex
           hasWarning:colorWarnings
                action:^(int newIndex) {
                    self.panelAccentColor = colorValues[newIndex];
                    panelAccentColor = self.panelAccentColor;
                    __strong __typeof__(weakSelfOutside) ss = weakSelfOutside;
                    if (ss) [ss reloadAllViews];
                }];

    y += 10;
    [self addSliderTo:container
                 atY:&y
            withText:LocalizedStringObjC(ENCRYPT_NS("Menu Transparency"))
           valueRef:&self->menuAlpha
                min:0.5f
                max:1.0f
            onChange:^(float newAlpha) {
                self->menuAlpha = fmaxf(0.5f, fminf(newAlpha, 1.0f));
                if (self->menuContainer) self->menuContainer.alpha = self->menuAlpha;
            }];

    y += 10;
    [self addActionButtonTo:container
                       atY:&y
                  withIcon:iconSave
                  iconTint:self.panelAccentColor
                      text:LocalizedStringObjC(ENCRYPT_NS("Save Changes"))
               actionBlock:^{
                   __strong __typeof__(weakSelfOutside) ss = weakSelfOutside;
                   if (ss) [ss saveSettings];
               }];

    [self addActionButtonTo:container
                       atY:&y
                  withIcon:iconRestore
                  iconTint:self.panelAccentColor
                      text:LocalizedStringObjC(ENCRYPT_NS("Restore Defaults"))
               actionBlock:^{
                   __strong __typeof__(weakSelfOutside) ss = weakSelfOutside;
                   if (ss) {
                       [ss resetSettingsToDefaults];
                       headerNeedsLanguageRefresh = YES;
                       [ss reloadAllViews];
                   }
               }];

    container.frame = CGRectMake(18, 0, parent.bounds.size.width - 36, y);
    scroll.contentSize = CGSizeMake(parent.bounds.size.width, y + 10);
}

- (void)buildAccountViewInto:(UIView *)parent startY:(CGFloat)startY {
    PanelVerifyIdentity();
    UILabel* label=[[UILabel alloc] initWithFrame:CGRectMake(14,startY,parent.bounds.size.width-28,100)];
    label.text=[NSString stringWithFormat:@"%s\nOB56 · LOCAL MODE · NO API\n%@",PanelTitle(),OB56RuntimeReady() ? @"Matching game binary loaded" : @"Waiting for matching OB56 binary"];
    label.font=fontRegular ?: [UIFont systemFontOfSize:14];
    label.textColor=self.panelAccentColor; label.numberOfLines=0;
    [parent addSubview:label];
    CGFloat y=startY+110;
    [self addActionButtonTo:parent atY:&y withIcon:iconAccount iconTint:self.panelAccentColor text:@"Telegram Channel" actionBlock:^{PanelOpenChannel();}];
}

- (void)buildVersionViewInto:(UIView *)parent startY:(CGFloat)startY {
    CGFloat y = startY;

NSString *version = (g_savedVersionName.size() > 0)
    ? [NSString stringWithUTF8String:g_savedVersionName.c_str()]
    : ENCRYPT_NS("UNKNOWN");


    if (!version || version.length == 0) {
        version = ENCRYPT_NS("UNKNOWN");
    } else {
        NSRegularExpression *regex = [NSRegularExpression regularExpressionWithPattern:@"\\d+(\\.\\d+)*"
                                                                                options:0
                                                                                  error:nil];
        NSTextCheckingResult *match = [regex firstMatchInString:version options:0 range:NSMakeRange(0, version.length)];
        if (match) {
            version = [version substringWithRange:match.range];
        } else {
            version = ENCRYPT_NS("UNKNOWN");
        }
    }

    NSString *trialMarker = LocalizedStringObjC(ENCRYPT_NS("trial"));
    BOOL isTrial = [version.uppercaseString containsString:trialMarker.uppercaseString];

    if (isTrial) {
        NSMutableString *text = [NSMutableString string];
        [text appendString:LocalizedStringObjC(ENCRYPT_NS("trial_text_1"))];
        [text appendString:@"\n"];
        [text appendString:LocalizedStringObjC(ENCRYPT_NS("trial_text_2"))];

        NSMutableAttributedString *attr = [[NSMutableAttributedString alloc] initWithString:text];
        UIFont *font = fontRegular ?: [UIFont systemFontOfSize:14];
        if (!font) font = [UIFont systemFontOfSize:15];
        [attr addAttribute:NSFontAttributeName value:font range:NSMakeRange(0, attr.length)];
        [attr addAttribute:NSForegroundColorAttributeName value:[UIColor colorWithWhite:0.7 alpha:1.0] range:NSMakeRange(0, attr.length)];

        UIColor *highlightColor = self.panelAccentColor;
        NSArray *highlights = @[
            LocalizedStringObjC(ENCRYPT_NS("highlight_trial")),
            LocalizedStringObjC(ENCRYPT_NS("highlight_testing")),
            LocalizedStringObjC(ENCRYPT_NS("highlight_feedback")),
            LocalizedStringObjC(ENCRYPT_NS("highlight_release")),
            LocalizedStringObjC(ENCRYPT_NS("highlight_improve"))
        ];

        for (NSString *word in highlights) {
            NSRange r = [text rangeOfString:word options:NSCaseInsensitiveSearch];
            if (r.location != NSNotFound) {
                [attr addAttribute:NSForegroundColorAttributeName value:highlightColor range:r];
            }
        }

        UILabel *trialLabel = [[UILabel alloc] initWithFrame:CGRectMake(14, y, parent.bounds.size.width - 28, 100)];
        trialLabel.attributedText = attr;
        trialLabel.numberOfLines = 0;
        [trialLabel sizeToFit];
        [parent addSubview:trialLabel];
        y += trialLabel.frame.size.height + 10;
    }

    NSTimeInterval ts = g_versionCreatedTimestamp;
    if (ts < 946684800 || ts > 4102444800) {
        ts = [[NSDate date] timeIntervalSince1970];
    }

    NSDate *buildDate = [NSDate dateWithTimeIntervalSince1970:ts];
    NSDateFormatter *formatter = [[NSDateFormatter alloc] init];
    formatter.locale = [[NSLocale alloc] initWithLocaleIdentifier:@"en_US"];
    formatter.dateFormat = @"MMMM dd yyyy HH:mm:ss";
    NSString *formattedDate = [formatter stringFromDate:buildDate];

    NSString *buildVersion = @"OB56";
    NSString *prefix = LocalizedStringObjC(ENCRYPT_NS("build_prefix"));
    NSString *suffix = LocalizedStringObjC(ENCRYPT_NS("build_suffix"));
    NSString *finalLine;

if (currentLanguage == AppLanguagePortuguese) {
    finalLine = [NSString stringWithFormat:ENCRYPT_NS("Esta compilação é a versão %@, desenvolvida em %@ para a versão do jogo %@."), version, formattedDate, buildVersion];
} else if (currentLanguage == AppLanguageVietnamese) {
    finalLine = [NSString stringWithFormat:ENCRYPT_NS("Bản dựng này là phiên bản %@, được phát triển vào %@ cho phiên bản trò chơi %@."), version, formattedDate, buildVersion];
} else if (currentLanguage == AppLanguageSpanish) {
    finalLine = [NSString stringWithFormat:ENCRYPT_NS("Esta compilación es la versión %@, desarrollada el %@ para la versión del juego %@."), version, formattedDate, buildVersion];
} else {
    finalLine = [NSString stringWithFormat:ENCRYPT_NS("This build is version %@, developed on %@ for game version %@."), version, formattedDate, buildVersion];
}

    NSMutableAttributedString *attrBuild = [[NSMutableAttributedString alloc] initWithString:finalLine];
    UIFont *font = fontRegular ?: [UIFont systemFontOfSize:14];
    if (!font) font = [UIFont systemFontOfSize:15];
    [attrBuild addAttribute:NSFontAttributeName value:font range:NSMakeRange(0, attrBuild.length)];
    [attrBuild addAttribute:NSForegroundColorAttributeName value:[UIColor colorWithWhite:0.7 alpha:1.0] range:NSMakeRange(0, attrBuild.length)];

    UIColor *highlightColor = self.panelAccentColor;

    NSRange r1 = [finalLine rangeOfString:formattedDate];
    if (r1.location != NSNotFound) {
        [attrBuild addAttribute:NSForegroundColorAttributeName value:highlightColor range:r1];
    }

    NSRange r2 = [finalLine rangeOfString:buildVersion];
    if (r2.location != NSNotFound) {
        [attrBuild addAttribute:NSForegroundColorAttributeName value:highlightColor range:r2];
    }

    NSRange r3 = [finalLine rangeOfString:version];
    if (r3.location != NSNotFound) {
        [attrBuild addAttribute:NSForegroundColorAttributeName value:highlightColor range:r3];
    }

    UILabel *buildLabel = [[UILabel alloc] initWithFrame:CGRectMake(14, y, parent.bounds.size.width - 28, 20)];
    buildLabel.attributedText = attrBuild;
    buildLabel.numberOfLines = 0;
    [buildLabel sizeToFit];
    [parent addSubview:buildLabel];
}

- (void)handlePan:(UIPanGestureRecognizer *)gesture {
    UIView *target = gesture.view;
    CGPoint touchPoint = [gesture locationInView:target];

    UIView *touchedView = [target hitTest:touchPoint withEvent:nil];
    if (touchedView.tag == 7001 || [touchedView isKindOfClass:[UIButton class]]) {
        return;
    }

    CGPoint globalTouch = [gesture locationInView:self.view];

    if (gesture.state == UIGestureRecognizerStateBegan) {
        initialTouchPoint = globalTouch;
    } else if (gesture.state == UIGestureRecognizerStateChanged) {
        CGFloat dx = globalTouch.x - initialTouchPoint.x;
        CGFloat dy = globalTouch.y - initialTouchPoint.y;
        CGPoint newCenter = CGPointMake(menuContainer.center.x + dx, menuContainer.center.y + dy);
        menuContainer.center = newCenter;
        initialTouchPoint = globalTouch;

        for (UIView *overlay in self.view.subviews) {
            if (overlay.tag == 100000 && !overlay.hidden) {
                NSArray *refs = overlay.accessibilityElements;
                if (refs.count >= 2) {
                    UIView *comboContainer = refs[0];
                    UIView *dropdown = refs[1];
                    CGRect containerInWindow = [comboContainer convertRect:comboContainer.bounds toView:self.view];
                    dropdown.frame = CGRectMake(containerInWindow.origin.x,
                                                containerInWindow.origin.y + comboContainer.frame.size.height + 2,
                                                dropdown.frame.size.width,
                                                dropdown.frame.size.height);
                }
            }
        }
    }
}

- (BOOL)gestureRecognizer:(UIGestureRecognizer *)gestureRecognizer shouldReceiveTouch:(UITouch *)touch {
    if ([gestureRecognizer.view isKindOfClass:[_a9DkPq7LsTv0 class]]) {
        _a9DkPq7LsTv0 *overlay = (_a9DkPq7LsTv0 *)gestureRecognizer.view;
        CGPoint location = [touch locationInView:overlay];
        for (UIView *view in overlay._xR3mZ28JqU1o) {
            if (view && [view window]) {
                CGPoint pointInView = [overlay convertPoint:location toView:view];
                if ([view pointInside:pointInView withEvent:nil]) {
                    return NO;
                }
            }
        }
    }
    return YES;
}


- (void)preloadIconsAndFonts {
    static dispatch_once_t onceToken;
    dispatch_once(&onceToken, ^{
        iconEye     = [self imageFromBase64:ICON_EYE_BASE64];
        iconAimbot  = [self imageFromBase64:ICON_CROSSHAIR_BASE64];
        iconMisc    = [self imageFromBase64:ICON_MISC_BASE64];
        iconWeapon  = [self imageFromBase64:ICON_WEAPON_BASE64];
        iconSettings= [self imageFromBase64:ICON_SETTINGS_BASE64];
        iconAccount = [self imageFromBase64:ICON_ACCOUNT_BASE64];
        iconVersion = [self imageFromBase64:ICON_VERSION_BASE64];
        iconCheck   = [self imageFromBase64:ICON_CHECK_BASE64];
        iconWarning = [self imageFromBase64:ICON_WARNING_BASE64];
        iconSave    = [self imageFromBase64:ICON_SAVE_BASE64];
        iconRestore = [self imageFromBase64:ICON_RESTORE_BASE64];
        arrowDown   = [self imageFromBase64:ICON_ARROWDOWN_BASE64];

        fontRegular  = [self registerFontFromBase64:InterRegular_base64 name:[NSString stringWithUTF8String:ENCRYPT_CSTR("Inter-Regular")] size:14];
        fontSemiBold = [self registerFontFromBase64:InterSemiBold_base64 name:[NSString stringWithUTF8String:ENCRYPT_CSTR("Inter-SemiBold")] size:14];
    });
}

- (UIImage *)imageFromBase64:(const char *)base64 {
    NSString *base64Str = [NSString stringWithUTF8String:base64];
    NSData *data = [[NSData alloc] initWithBase64EncodedString:base64Str options:0];
    return [UIImage imageWithData:data];
}

- (UIFont *)registerFontFromBase64:(const char *)base64 name:(NSString *)fontName size:(CGFloat)size {
    NSString *base64Str = [NSString stringWithUTF8String:base64];
    NSData *fontData = [[NSData alloc] initWithBase64EncodedString:base64Str options:0];
    if (!fontData) return [UIFont systemFontOfSize:size];
    
    CGDataProviderRef provider = CGDataProviderCreateWithCFData((__bridge CFDataRef)fontData);
    CGFontRef font = CGFontCreateWithDataProvider(provider);
    if (font) {
        CTFontManagerRegisterGraphicsFont(font, NULL);
        UIFont *customFont = [UIFont fontWithName:fontName size:size];
        CGFontRelease(font);
        CGDataProviderRelease(provider);
        return customFont ?: [UIFont systemFontOfSize:size];
    }

    CGDataProviderRelease(provider);
    return [UIFont systemFontOfSize:size];
}

UIColor* GetLinkedColorFromLabel(UILabel* label) {
    return [UIColor whiteColor]; 
}

@end

__attribute__((constructor))
static void __loadAssetsOnce(void) {
    dispatch_async(dispatch_get_main_queue(), ^{
        __strong id obj = [[_m1Bf03WvGkXe alloc] init];
        [obj preloadIconsAndFonts];
    });
}

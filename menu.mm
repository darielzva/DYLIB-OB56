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

// --- ESP color picker views (SV square + hue/alpha strips, like the reference modal) ---
static UIColor *ESPHSVUIColor(CGFloat h, CGFloat s, CGFloat v, CGFloat a) {
    CGFloat hh = fmod(fmax(h, 0.0), 1.0) * 6.0;
    CGFloat f = hh - floor(hh);
    CGFloat p = v * (1.0 - s), q = v * (1.0 - s * f), t = v * (1.0 - s * (1.0 - f));
    CGFloat r = 0, g = 0, b = 0;
    switch ((int)floor(hh) % 6) {
        case 0: r = v; g = t; b = p; break;
        case 1: r = q; g = v; b = p; break;
        case 2: r = p; g = v; b = t; break;
        case 3: r = p; g = q; b = v; break;
        case 4: r = t; g = p; b = v; break;
        default: r = v; g = p; b = q; break;
    }
    return [UIColor colorWithRed:r green:g blue:b alpha:a];
}

static void ESPRGBToHSV(float r, float g, float b, float *h, float *s, float *v) {
    float mx = fmaxf(r, fmaxf(g, b));
    float mn = fminf(r, fminf(g, b));
    float d = mx - mn;
    float hue = 0.0f;
    if (d > 0.0001f) {
        if (mx == r) hue = fmodf((g - b) / d, 6.0f);
        else if (mx == g) hue = (b - r) / d + 2.0f;
        else hue = (r - g) / d + 4.0f;
        hue /= 6.0f;
        if (hue < 0.0f) hue += 1.0f;
    }
    *h = hue;
    *s = (mx > 0.0001f) ? d / mx : 0.0f;
    *v = mx;
}

static void ESPHSVToRGB(float h, float s, float v, float *r, float *g, float *b) {
    UIColor *c = ESPHSVUIColor(h, s, v, 1.0);
    CGFloat cr, cg, cb, ca;
    [c getRed:&cr green:&cg blue:&cb alpha:&ca];
    *r = (float)cr; *g = (float)cg; *b = (float)cb;
}

static UIColor *ESPUIColorFromRGBA(const float c[4]) {
    return [UIColor colorWithRed:c[0] green:c[1] blue:c[2] alpha:c[3]];
}

static float g_colorClipboard[4] = { 1.0f, 1.0f, 1.0f, 1.0f };
static BOOL g_colorClipboardHas = NO;

@interface _ESPHSVSquareView : UIView
@property (nonatomic, assign) CGFloat hue;
@property (nonatomic, assign) CGFloat saturation;
@property (nonatomic, assign) CGFloat value;
@end

@implementation _ESPHSVSquareView
- (void)drawRect:(CGRect)rect {
    CGContextRef ctx = UIGraphicsGetCurrentContext();
    CGColorSpaceRef space = CGColorSpaceCreateDeviceRGB();

    CGContextSetFillColorWithColor(ctx, ESPHSVUIColor(self.hue, 1.0, 1.0, 1.0).CGColor);
    CGContextFillRect(ctx, rect);

    CGFloat whiteComps[8] = { 1, 1, 1, 1, 1, 1, 1, 0 };
    CGFloat whiteLocs[2] = { 0, 1 };
    CGGradientRef whiteGrad = CGGradientCreateWithColorComponents(space, whiteComps, whiteLocs, 2);
    CGContextDrawLinearGradient(ctx, whiteGrad, CGPointMake(rect.origin.x, CGRectGetMidY(rect)),
                                CGPointMake(CGRectGetMaxX(rect), CGRectGetMidY(rect)), 0);
    CGGradientRelease(whiteGrad);

    CGFloat blackComps[8] = { 0, 0, 0, 0, 0, 0, 0, 1 };
    CGGradientRef blackGrad = CGGradientCreateWithColorComponents(space, blackComps, whiteLocs, 2);
    CGContextDrawLinearGradient(ctx, blackGrad, CGPointMake(CGRectGetMidX(rect), rect.origin.y),
                                CGPointMake(CGRectGetMidX(rect), CGRectGetMaxY(rect)), 0);
    CGGradientRelease(blackGrad);
    CGColorSpaceRelease(space);

    CGFloat tx = rect.origin.x + self.saturation * rect.size.width;
    CGFloat ty = rect.origin.y + (1.0 - self.value) * rect.size.height;
    CGRect thumbRect = CGRectMake(tx - 7, ty - 7, 14, 14);
    CGContextSetLineWidth(ctx, 3.0);
    CGContextSetStrokeColorWithColor(ctx, [UIColor blackColor].CGColor);
    CGContextStrokeEllipseInRect(ctx, thumbRect);
    CGContextSetLineWidth(ctx, 1.5);
    CGContextSetStrokeColorWithColor(ctx, [UIColor whiteColor].CGColor);
    CGContextStrokeEllipseInRect(ctx, thumbRect);
}
@end

@interface _ESPStripView : UIView
@property (nonatomic, assign) NSInteger mode; // 0 = hue, 1 = alpha
@property (nonatomic, assign) CGFloat hue;
@property (nonatomic, assign) CGFloat colorAlpha;
@property (nonatomic, strong) UIColor *baseColor;
@end

@implementation _ESPStripView
- (void)drawRect:(CGRect)rect {
    CGContextRef ctx = UIGraphicsGetCurrentContext();
    CGColorSpaceRef space = CGColorSpaceCreateDeviceRGB();

    if (self.mode == 0) {
        CGFloat comps[7 * 4];
        CGFloat locs[7];
        for (int i = 0; i < 7; i++) {
            CGFloat r, g, b, a;
            [ESPHSVUIColor(i / 6.0, 1.0, 1.0, 1.0) getRed:&r green:&g blue:&b alpha:&a];
            comps[i * 4 + 0] = r; comps[i * 4 + 1] = g; comps[i * 4 + 2] = b; comps[i * 4 + 3] = 1;
            locs[i] = i / 6.0;
        }
        CGGradientRef grad = CGGradientCreateWithColorComponents(space, comps, locs, 7);
        CGContextDrawLinearGradient(ctx, grad, CGPointMake(CGRectGetMidX(rect), rect.origin.y),
                                    CGPointMake(CGRectGetMidX(rect), CGRectGetMaxY(rect)), 0);
        CGGradientRelease(grad);
    } else {
        CGFloat cell = 8.0;
        for (CGFloat y = rect.origin.y; y < CGRectGetMaxY(rect); y += cell) {
            for (CGFloat x = rect.origin.x; x < CGRectGetMaxX(rect); x += cell) {
                BOOL dark = ((int)((x - rect.origin.x) / cell) + (int)((y - rect.origin.y) / cell)) % 2 == 0;
                CGContextSetFillColorWithColor(ctx, (dark ? [UIColor colorWithWhite:0.88 alpha:1.0]
                                                           : [UIColor colorWithWhite:0.58 alpha:1.0]).CGColor);
                CGContextFillRect(ctx, CGRectMake(x, y, cell, cell));
            }
        }
        CGFloat r = 1, g = 1, b = 1, a = 1;
        if (self.baseColor) [self.baseColor getRed:&r green:&g blue:&b alpha:&a];
        CGFloat comps[8] = { (CGFloat)r, (CGFloat)g, (CGFloat)b, 1, (CGFloat)r, (CGFloat)g, (CGFloat)b, 0 };
        CGFloat locs[2] = { 0, 1 };
        CGGradientRef grad = CGGradientCreateWithColorComponents(space, comps, locs, 2);
        CGContextDrawLinearGradient(ctx, grad, CGPointMake(CGRectGetMidX(rect), rect.origin.y),
                                    CGPointMake(CGRectGetMidX(rect), CGRectGetMaxY(rect)), 0);
        CGGradientRelease(grad);
    }
    CGColorSpaceRelease(space);

    CGFloat frac = (self.mode == 0) ? self.hue : (1.0 - self.colorAlpha);
    CGFloat ty = rect.origin.y + frac * rect.size.height;
    CGRect thumbRect = CGRectMake(rect.origin.x + 1.5, ty - 5.5, rect.size.width - 3, 11);
    UIBezierPath *thumb = [UIBezierPath bezierPathWithRoundedRect:thumbRect cornerRadius:5];
    [UIColor.whiteColor setFill];
    [thumb fill];
    CGContextSetStrokeColorWithColor(ctx, [UIColor blackColor].CGColor);
    CGContextSetLineWidth(ctx, 1.0);
    [thumb stroke];
}
@end

static _m1Bf03WvGkXe *gMenuController = nil;
static int selectedColorIndex = 0;
static UIColor *strongColor = nil;
UIColor *panelAccentColor = nil;

BOOL gLightTheme = NO;
static BOOL (^gDimProvider)(void) = nil;
static NSMutableArray *gDimRows = nil;

static const CGFloat kMenuW = 530.0;
static const CGFloat kMenuH = 346.0;
static const CGFloat kTopH = 44.0;
static const CGFloat kSidebarW = 138.0;

typedef NS_ENUM(NSUInteger, MenuTab) {
    MenuTabVisuals = 0,
    MenuTabAimbot  = 1,
    MenuTabWeapon  = 2,
    MenuTabMisc    = 3,
    MenuTabSettings= 4,
    MenuTabAccount = 5,
    MenuTabVersion = 6
};

static UIColor *flkRGB(CGFloat r, CGFloat g, CGFloat b) {
    return [UIColor colorWithRed:r / 255.0 green:g / 255.0 blue:b / 255.0 alpha:1.0];
}
// Dark theme (default, matches reference)
static UIColor *flkColor(void)    { return gLightTheme ? flkRGB(255, 255, 255) : flkRGB(11, 11, 13); }
static UIColor *flkBg(void)       { return gLightTheme ? flkRGB(255, 255, 255) : flkRGB(11, 11, 13); }
static UIColor *flkSidebar(void)  { return gLightTheme ? flkRGB(245, 245, 247) : flkRGB(15, 15, 17); }
static UIColor *flkCard(void)     { return gLightTheme ? flkRGB(239, 239, 244) : flkRGB(28, 28, 32); }
static UIColor *flkTrack(void)    { return gLightTheme ? flkRGB(214, 214, 221) : flkRGB(52, 52, 58); }
static UIColor *flkLine(void)     { return gLightTheme ? flkRGB(230, 230, 235) : flkRGB(30, 30, 34); }
static UIColor *flkText(void)     { return gLightTheme ? flkRGB(18, 18, 22) : flkRGB(242, 242, 245); }
static UIColor *flkSub(void)      { return gLightTheme ? flkRGB(110, 110, 120) : flkRGB(142, 142, 150); }
static UIColor *flkDim(void)      { return gLightTheme ? flkRGB(186, 186, 194) : flkRGB(92, 92, 99); }
static UIColor *flkActiveRow(void){ return gLightTheme ? flkRGB(232, 232, 238) : flkRGB(42, 42, 47); }
static UIColor *flkIconBox(void)  { return gLightTheme ? flkRGB(228, 228, 234) : flkRGB(38, 38, 43); }
static UIColor *flkIconIdle(void) { return gLightTheme ? flkRGB(118, 118, 128) : flkRGB(160, 160, 168); }
static UIColor *flkSegBg(void)    { return gLightTheme ? flkRGB(232, 232, 237) : flkRGB(42, 42, 46); }
static UIColor *flkSideText(void) { return gLightTheme ? flkRGB(58, 58, 66) : flkRGB(201, 201, 207); }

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
    UIView *topBarView;
    UIView *topLineView;
    UIView *dividerView;
    UIView *themeToggleView;
    UIView *sidebarFooterView;
    UILabel *sidebarFooterLabel;
    UIView *colorModalOverlay;
    UIView *colorModalPanel;
    _ESPHSVSquareView *colorSquareView;
    _ESPStripView *colorHueView;
    _ESPStripView *colorAlphaView;
    UIButton *colorSwatchButton;
    float *colorEditPtr;
    CGFloat colorEditHue, colorEditSat, colorEditVal, colorEditAlpha;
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
        @(oxorany("selectedColorIndex")): @(selectedColorIndex),
        @(oxorany("lightTheme")): @(gLightTheme),
        @(oxorany("espBoxColor")): @[@(espBoxColor[0]), @(espBoxColor[1]), @(espBoxColor[2]), @(espBoxColor[3])],
        @(oxorany("espLineColor")): @[@(espLineColor[0]), @(espLineColor[1]), @(espLineColor[2]), @(espLineColor[3])],
        @(oxorany("espHealthColor")): @[@(espHealthColor[0]), @(espHealthColor[1]), @(espHealthColor[2]), @(espHealthColor[3])],
        @(oxorany("espNameColor")): @[@(espNameColor[0]), @(espNameColor[1]), @(espNameColor[2]), @(espNameColor[3])],
        @(oxorany("espDistanceColor")): @[@(espDistanceColor[0]), @(espDistanceColor[1]), @(espDistanceColor[2]), @(espDistanceColor[3])],
        @(oxorany("espSkeletonColor")): @[@(espSkeletonColor[0]), @(espSkeletonColor[1]), @(espSkeletonColor[2]), @(espSkeletonColor[3])],
        @(oxorany("espCountColor")): @[@(espCountColor[0]), @(espCountColor[1]), @(espCountColor[2]), @(espCountColor[3])],
        @(oxorany("fovColor")): @[@(fovColor[0]), @(fovColor[1]), @(fovColor[2]), @(fovColor[3])],
        @(oxorany("accentColor")): @[@(accentColor[0]), @(accentColor[1]), @(accentColor[2]), @(accentColor[3])],
        @(oxorany("espCountSize")): @(espCountSize),
        @(oxorany("AimProb")): @(AimProb)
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
    gLightTheme = [dict[@(oxorany("lightTheme"))] boolValue];

    void (^loadEspColor)(NSString *, float *) = ^(NSString *key, float *dst) {
        NSArray *arr = dict[key];
        if ([arr isKindOfClass:[NSArray class]] && arr.count == 4) {
            for (int i = 0; i < 4; i++) dst[i] = [arr[i] floatValue];
        }
    };
    loadEspColor(@(oxorany("espBoxColor")), espBoxColor);
    loadEspColor(@(oxorany("espLineColor")), espLineColor);
    loadEspColor(@(oxorany("espHealthColor")), espHealthColor);
    loadEspColor(@(oxorany("espNameColor")), espNameColor);
    loadEspColor(@(oxorany("espDistanceColor")), espDistanceColor);
    loadEspColor(@(oxorany("espSkeletonColor")), espSkeletonColor);
    loadEspColor(@(oxorany("espCountColor")), espCountColor);
    loadEspColor(@(oxorany("fovColor")), fovColor);
    BOOL hasSavedAccent = (dict[@(oxorany("accentColor"))] != nil);
    loadEspColor(@(oxorany("accentColor")), accentColor);
    espCountSize = [dict[@(oxorany("espCountSize"))] floatValue];
    if (espCountSize <= 0.0f) espCountSize = 20.0f;
    AimProb = [dict[@(oxorany("AimProb"))] floatValue];
    if (AimProb <= 0.0f) AimProb = 100.0f;

    if (!colorValues || selectedColorIndex < 0 || selectedColorIndex >= colorValues.count) {
        selectedColorIndex = 0;
    }

    if (!hasSavedAccent) {
        UIColor *c = colorValues[selectedColorIndex];
        CGFloat cr, cg, cb, ca;
        [c getRed:&cr green:&cg blue:&cb alpha:&ca];
        accentColor[0] = (float)cr; accentColor[1] = (float)cg; accentColor[2] = (float)cb; accentColor[3] = (float)ca;
    }

    self.panelAccentColor = [UIColor colorWithRed:accentColor[0] green:accentColor[1] blue:accentColor[2] alpha:1.0];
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

    selectedColorIndex = 26;
    gLightTheme = NO;

    espBoxColor[0] = 0.0f; espBoxColor[1] = 1.0f; espBoxColor[2] = 0.0f; espBoxColor[3] = 1.0f;
    espLineColor[0] = 1.0f; espLineColor[1] = 1.0f; espLineColor[2] = 1.0f; espLineColor[3] = 1.0f;
    espHealthColor[0] = 0.0f; espHealthColor[1] = 1.0f; espHealthColor[2] = 0.15f; espHealthColor[3] = 1.0f;
    espNameColor[0] = 1.0f; espNameColor[1] = 1.0f; espNameColor[2] = 1.0f; espNameColor[3] = 1.0f;
    espDistanceColor[0] = 1.0f; espDistanceColor[1] = 1.0f; espDistanceColor[2] = 1.0f; espDistanceColor[3] = 1.0f;
    espSkeletonColor[0] = 1.0f; espSkeletonColor[1] = 1.0f; espSkeletonColor[2] = 1.0f; espSkeletonColor[3] = 1.0f;
    espCountColor[0] = 1.0f; espCountColor[1] = 0.12f; espCountColor[2] = 0.12f; espCountColor[3] = 1.0f;
    espCountSize = 20.0f;
    fovColor[0] = 0.12f; fovColor[1] = 0.52f; fovColor[2] = 0.97f; fovColor[3] = 0.9f;
    accentColor[0] = 0.12f; accentColor[1] = 0.52f; accentColor[2] = 0.97f; accentColor[3] = 1.0f;
    AimProb = 100.0f;
    strongColor = [UIColor colorWithRed:0.12 green:0.52 blue:0.97 alpha:1.0];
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
        LocalizedStringObjC(ENCRYPT_NS("Sunset Orange")),
        LocalizedStringObjC(ENCRYPT_NS("Blue"))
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
    [UIColor colorWithRed:1.0 green:0.37 blue:0.0 alpha:1.0],   // Sunset Orange
    [UIColor colorWithRed:0.12 green:0.52 blue:0.97 alpha:1.0]  // Blue (default, matches reference)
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

    CGSize screenSize = UIScreen.mainScreen.bounds.size;
    CGRect menuFrame = CGRectMake((screenSize.width - kMenuW) / 2,
                                  (screenSize.height - kMenuH) / 2,
                                  kMenuW,
                                  kMenuH);

    menuContainer = [[UIView alloc] initWithFrame:menuFrame];
    menuContainer.alpha = menuAlpha;
    menuContainer.layer.cornerRadius = 14;
    menuContainer.layer.masksToBounds = YES;
    menuContainer.layer.borderWidth = 0.5;
    [self.view addSubview:menuContainer];

    topBarView = [[UIView alloc] initWithFrame:CGRectMake(0, 0, kMenuW, kTopH)];
    topBarView.userInteractionEnabled = YES;
    [menuContainer addSubview:topBarView];

    UIPanGestureRecognizer *pan = [[UIPanGestureRecognizer alloc] initWithTarget:self action:@selector(handlePan:)];
    pan.delaysTouchesBegan = NO;
    pan.cancelsTouchesInView = NO;
    [topBarView addGestureRecognizer:pan];

    UITapGestureRecognizer *tap = [[UITapGestureRecognizer alloc] init];
    tap.cancelsTouchesInView = NO;
    objc_setAssociatedObject(tap, "headerCallback", ^{
        __ZZeTgkAiCj();
    }, OBJC_ASSOCIATION_COPY_NONATOMIC);
    [tap addTarget:self action:@selector(_handleTapGesture:)];
    [topBarView addGestureRecognizer:tap];

    topLineView = [[UIView alloc] initWithFrame:CGRectMake(0, kTopH - 0.5, kMenuW, 0.5)];
    topLineView.userInteractionEnabled = NO;
    [menuContainer addSubview:topLineView];

    self.sidebarScroll = [[UIScrollView alloc] initWithFrame:CGRectMake(0, kTopH, kSidebarW, kMenuH - kTopH - 26)];
    self.sidebarScroll.showsVerticalScrollIndicator = NO;
    [menuContainer addSubview:self.sidebarScroll];

    sidebarView = [[UIView alloc] initWithFrame:CGRectZero];
    [self.sidebarScroll addSubview:sidebarView];

    contentView = [[UIView alloc] initWithFrame:CGRectMake(kSidebarW, kTopH, kMenuW - kSidebarW, kMenuH - kTopH)];
    [menuContainer addSubview:contentView];

    dividerView = [[UIView alloc] initWithFrame:CGRectMake(kSidebarW - 0.5, kTopH, 0.5, kMenuH - kTopH)];
    dividerView.userInteractionEnabled = NO;
    [menuContainer addSubview:dividerView];

    sidebarFooterView = [[UIView alloc] initWithFrame:CGRectMake(0, kMenuH - 26, kSidebarW, 26)];
    sidebarFooterView.userInteractionEnabled = NO;
    [menuContainer addSubview:sidebarFooterView];

    sidebarFooterLabel = [[UILabel alloc] initWithFrame:CGRectMake(16, kMenuH - 26, kSidebarW - 24, 26)];
    sidebarFooterLabel.font = fontRegular ? [fontRegular fontWithSize:11] : [UIFont systemFontOfSize:11];
    sidebarFooterLabel.text = @"Didier Xit 1.0";
    [menuContainer addSubview:sidebarFooterLabel];

    [self applyTheme];
}

- (void)applyTheme {
    menuContainer.backgroundColor = flkColor();
    menuContainer.layer.borderColor = flkLine().CGColor;
    topBarView.backgroundColor = flkColor();
    topLineView.backgroundColor = flkLine();
    self.sidebarScroll.backgroundColor = flkSidebar();
    contentView.backgroundColor = flkBg();
    dividerView.backgroundColor = flkLine();
    sidebarFooterView.backgroundColor = flkSidebar();
    sidebarFooterLabel.textColor = flkSub();
    [self buildTopBar];
    [self reloadAllViews];
}

- (UIImage *)sunImageWithColor:(UIColor *)color {
    UIGraphicsImageRendererFormat *fmt = [UIGraphicsImageRendererFormat defaultFormat];
    fmt.opaque = NO;
    UIGraphicsImageRenderer *renderer = [[UIGraphicsImageRenderer alloc] initWithSize:CGSizeMake(16, 16) format:fmt];
    return [renderer imageWithActions:^(UIGraphicsImageRendererContext *ctx) {
        CGContextRef c = ctx.CGContext;
        CGContextSetStrokeColorWithColor(c, color.CGColor);
        CGContextSetFillColorWithColor(c, color.CGColor);
        CGContextSetLineWidth(c, 1.6);
        CGContextSetLineCap(c, kCGLineCapRound);
        CGContextFillEllipseInRect(c, CGRectMake(5.2, 5.2, 5.6, 5.6));
        for (int i = 0; i < 8; i++) {
            CGFloat a = i * M_PI / 4.0;
            CGContextMoveToPoint(c, 8 + cos(a) * 5.4, 8 + sin(a) * 5.4);
            CGContextAddLineToPoint(c, 8 + cos(a) * 7.3, 8 + sin(a) * 7.3);
        }
        CGContextStrokePath(c);
    }];
}

- (UIImage *)moonImageWithColor:(UIColor *)color {
    UIGraphicsImageRendererFormat *fmt = [UIGraphicsImageRendererFormat defaultFormat];
    fmt.opaque = NO;
    UIGraphicsImageRenderer *renderer = [[UIGraphicsImageRenderer alloc] initWithSize:CGSizeMake(16, 16) format:fmt];
    return [renderer imageWithActions:^(UIGraphicsImageRendererContext *ctx) {
        CGContextRef c = ctx.CGContext;
        CGContextSetFillColorWithColor(c, color.CGColor);
        CGContextFillEllipseInRect(c, CGRectMake(2.4, 2.4, 11.2, 11.2));
        CGContextSetBlendMode(c, kCGBlendModeClear);
        CGContextFillEllipseInRect(c, CGRectMake(6.0, 1.0, 9.6, 9.6));
        CGContextSetBlendMode(c, kCGBlendModeNormal);
    }];
}

- (void)buildTopBar {
    for (UIView *sub in topBarView.subviews) {
        [sub removeFromSuperview];
    }

    NSArray<UIColor *> *dotColors = @[
        [UIColor colorWithRed:1.0 green:0.27 blue:0.25 alpha:1.0],
        [UIColor colorWithRed:1.0 green:0.72 blue:0.16 alpha:1.0],
        [UIColor colorWithRed:0.16 green:0.78 blue:0.24 alpha:1.0]
    ];
    for (int i = 0; i < 3; i++) {
        UIView *dot = [[UIView alloc] initWithFrame:CGRectMake(18 + i * 21, (kTopH - 12) / 2, 12, 12)];
        dot.backgroundColor = dotColors[i];
        dot.layer.cornerRadius = 6;
        dot.userInteractionEnabled = NO;
        [topBarView addSubview:dot];
    }

    topTitleLabel = [[UILabel alloc] initWithFrame:CGRectMake(88, 0, kMenuW - 176, kTopH)];
    topTitleLabel.textAlignment = NSTextAlignmentCenter;
    topTitleLabel.userInteractionEnabled = NO;
    [topBarView addSubview:topTitleLabel];

    CGFloat tw = 64, th = 30;
    themeToggleView = [[UIView alloc] initWithFrame:CGRectMake(kMenuW - 18 - tw, (kTopH - th) / 2, tw, th)];
    themeToggleView.backgroundColor = flkSegBg();
    themeToggleView.layer.cornerRadius = th / 2;
    [topBarView addSubview:themeToggleView];

    CGFloat circle = 24;
    for (int i = 0; i < 2; i++) {
        BOOL isSun = (i == 0);
        BOOL active = isSun ? gLightTheme : !gLightTheme;

        UIView *halo = [[UIView alloc] initWithFrame:CGRectMake((tw / 2 - circle) / 2 + i * (tw / 2), (th - circle) / 2, circle, circle)];
        halo.backgroundColor = active ? self.panelAccentColor : UIColor.clearColor;
        halo.layer.cornerRadius = circle / 2;
        halo.userInteractionEnabled = NO;
        [themeToggleView addSubview:halo];

        UIColor *iconColor = active ? UIColor.whiteColor : flkSub();
        UIImage *img = isSun ? [self sunImageWithColor:iconColor] : [self moonImageWithColor:iconColor];
        UIImageView *iv = [[UIImageView alloc] initWithImage:img];
        iv.frame = CGRectMake(0, 0, 16, 16);
        iv.center = CGPointMake(circle / 2, circle / 2);
        iv.contentMode = UIViewContentModeScaleAspectFit;
        iv.userInteractionEnabled = NO;
        [halo addSubview:iv];

        UIButton *btn = [UIButton buttonWithType:UIButtonTypeCustom];
        btn.frame = CGRectMake(i * (tw / 2), 0, tw / 2, th);
        btn.backgroundColor = UIColor.clearColor;
        btn.tag = i;
        [btn addTarget:self action:@selector(didTapThemeButton:) forControlEvents:UIControlEventTouchUpInside];
        [themeToggleView addSubview:btn];
    }
}

- (void)didTapThemeButton:(UIButton *)sender {
    BOOL wantLight = (sender.tag == 0);
    if (wantLight == gLightTheme) return;
    gLightTheme = wantLight;
    [self applyTheme];
    [self saveSettings];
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
    CGFloat itemHeight = 40, spacing = 2, sideInset = 8, topInset = 8, headerHeight = 30;
    CGFloat itemWidth = width - sideInset * 2;
    UIFont *regularFont = fontRegular ? [fontRegular fontWithSize:15] : [UIFont systemFontOfSize:15];
    UIFont *activeFont = fontSemiBold ? [fontSemiBold fontWithSize:15] : [UIFont systemFontOfSize:15 weight:UIFontWeightSemibold];
    UIFont *groupFont = fontSemiBold ? [fontSemiBold fontWithSize:13] : [UIFont systemFontOfSize:13 weight:UIFontWeightSemibold];

    NSArray<NSNumber *> *headerAt = @[@0, @4];
    NSArray<NSString *> *headerTitles = @[@"Features", @"General"];

    CGFloat cursor = topInset;

    for (int i = 0; i < (int)tabTitles.count; i++) {
        NSUInteger hIdx = [headerAt indexOfObject:@(i)];
        if (hIdx != NSNotFound) {
            UILabel *groupLabel = [[UILabel alloc] initWithFrame:CGRectMake(16, cursor + 8, width - 24, 16)];
            groupLabel.font = groupFont;
            groupLabel.textColor = flkSub();
            groupLabel.text = headerTitles[hIdx];
            [sidebarView addSubview:groupLabel];
            cursor += headerHeight;
        }

        BOOL selected = (i == (int)currentTab);

        UIView *tabItem = [[UIView alloc] initWithFrame:CGRectMake(0, cursor, width, itemHeight)];
        tabItem.tag = 1000 + i;

        UIView *bg = [[UIView alloc] initWithFrame:CGRectMake(sideInset, 0, itemWidth, itemHeight)];
        bg.tag = 2000;
        bg.backgroundColor = selected ? flkActiveRow() : UIColor.clearColor;
        bg.layer.cornerRadius = 12;
        bg.userInteractionEnabled = NO;
        [tabItem addSubview:bg];

        CGFloat boxSize = 30;
        UIView *iconBox = [[UIView alloc] initWithFrame:CGRectMake(7, (itemHeight - boxSize) / 2, boxSize, boxSize)];
        iconBox.backgroundColor = selected ? self.panelAccentColor : flkIconBox();
        iconBox.layer.cornerRadius = 9;
        iconBox.userInteractionEnabled = NO;
        [bg addSubview:iconBox];

        UIImageView *iconView = [[UIImageView alloc] initWithFrame:CGRectMake((boxSize - 16) / 2, (boxSize - 16) / 2, 16, 16)];
        iconView.tag = 3000;
        iconView.contentMode = UIViewContentModeScaleAspectFit;
        UIImage *iconImage = (i < (int)tabIcons.count) ? tabIcons[i] : nil;
        if (iconImage) {
            iconView.image = [iconImage imageWithRenderingMode:UIImageRenderingModeAlwaysTemplate];
        }
        iconView.tintColor = selected ? UIColor.whiteColor : flkIconIdle();
        [iconBox addSubview:iconView];

        UILabel *rowLabel = [[UILabel alloc] initWithFrame:CGRectMake(7 + boxSize + 10, 0, itemWidth - (7 + boxSize + 10) - 8, itemHeight)];
        rowLabel.font = selected ? activeFont : regularFont;
        rowLabel.textColor = selected ? flkText() : flkSideText();
        rowLabel.text = tabTitles[i];
        rowLabel.tag = 4000;
        [bg addSubview:rowLabel];

        UIButton *tap = [[UIButton alloc] initWithFrame:CGRectMake(0, 0, width, itemHeight)];
        tap.backgroundColor = UIColor.clearColor;
        tap.tag = i;
        [tap addTarget:self action:@selector(didTapTab:) forControlEvents:UIControlEventTouchUpInside];
        [tabItem addSubview:tap];

        [sidebarView addSubview:tabItem];
        cursor += itemHeight + spacing;
    }

    CGFloat totalHeight = cursor + topInset;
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

- (void)reloadAllViews {
    if (aimbotView) { [aimbotView removeFromSuperview]; aimbotView = nil; }
    if (visualsView) { [visualsView removeFromSuperview]; visualsView = nil; }
    if (weaponView) { [weaponView removeFromSuperview]; weaponView = nil; }
    if (miscView) { [miscView removeFromSuperview]; miscView = nil; }
    if (settingsView) { [settingsView removeFromSuperview]; settingsView = nil; }
    if (accountView) { [accountView removeFromSuperview]; accountView = nil; }
    if (versionView) { [versionView removeFromSuperview]; versionView = nil; }
    gDimRows = [NSMutableArray array];

    [self buildTopBar];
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
    NSString *name = [NSString stringWithUTF8String:PanelTitle()];
    NSString *tab = [self titleForCurrentTab];
    NSString *full = [NSString stringWithFormat:@"%@ — %@", name, tab];

    UIFont *nameFont = fontSemiBold ? [fontSemiBold fontWithSize:16] : [UIFont systemFontOfSize:16 weight:UIFontWeightBold];
    UIFont *tabFont = fontRegular ? [fontRegular fontWithSize:16] : [UIFont systemFontOfSize:16];

    NSMutableAttributedString *attr = [[NSMutableAttributedString alloc] initWithString:full];
    NSRange nameRange = NSMakeRange(0, name.length);
    NSRange tailRange = NSMakeRange(name.length, full.length - name.length);
    [attr addAttributes:@{NSFontAttributeName: nameFont, NSForegroundColorAttributeName: flkText()} range:nameRange];
    [attr addAttributes:@{NSFontAttributeName: tabFont, NSForegroundColorAttributeName: flkSub()} range:tailRange];
    topTitleLabel.attributedText = attr;
}

- (void)_handleTapGesture:(UIGestureRecognizer *)gesture {
    if (themeToggleView && CGRectContainsPoint(themeToggleView.frame, [gesture locationInView:topBarView])) return;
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

    UIView *header = [[UIView alloc] initWithFrame:CGRectMake(18, 14, contentView.bounds.size.width - 36, 36)];
    header.tag = 9999;
    header.backgroundColor = UIColor.clearColor;
    [contentView addSubview:header];

    UIFont *headingFont = fontSemiBold ? [fontSemiBold fontWithSize:23] : [UIFont systemFontOfSize:23 weight:UIFontWeightBold];
    UIFont *subFont = fontRegular ? [fontRegular fontWithSize:13] : [UIFont systemFontOfSize:13];

    UILabel *heading = [[UILabel alloc] initWithFrame:CGRectMake(0, 0, header.bounds.size.width - 130, 36)];
    heading.font = headingFont;
    heading.textColor = flkText();
    heading.text = [self titleForCurrentTab];
    [header addSubview:heading];

    int optionCount = 0;
    switch (currentTab) {
        case MenuTabVisuals:  optionCount = 8; break;
        case MenuTabAimbot:   optionCount = 12; break;
        case MenuTabWeapon:   optionCount = 3; break;
        case MenuTabMisc:     optionCount = 4; break;
        case MenuTabSettings: optionCount = 4; break;
        case MenuTabAccount:  optionCount = 1; break;
        case MenuTabVersion:  optionCount = 0; break;
    }

    if (optionCount > 0) {
        UILabel *subtitle = [[UILabel alloc] initWithFrame:CGRectMake(header.bounds.size.width - 130, 0, 130, 36)];
        subtitle.font = subFont;
        subtitle.textColor = flkSub();
        subtitle.textAlignment = NSTextAlignmentRight;
        subtitle.text = optionCount == 1 ? @"1 option" : [NSString stringWithFormat:@"%d options", optionCount];
        [header addSubview:subtitle];
    }

    CGFloat startY = 14 + 36 + 8;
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
    UIFont *headerFont = fontSemiBold ? [fontSemiBold fontWithSize:13] : [UIFont systemFontOfSize:13 weight:UIFontWeightSemibold];
    UILabel *headerLabel = [[UILabel alloc] initWithFrame:CGRectMake(0, *currentY + 4, parent.bounds.size.width, 18)];
    headerLabel.font = headerFont;
    headerLabel.textColor = flkSub();
    headerLabel.text = text;
    [parent addSubview:headerLabel];
    *currentY += 30;
}

- (void)registerDimView:(UIView *)view useColor:(BOOL)useColor {
    if (!gDimProvider) return;
    BOOL (^provider)(void) = gDimProvider;
    objc_setAssociatedObject(view, "dimProvider", provider, OBJC_ASSOCIATION_COPY_NONATOMIC);
    objc_setAssociatedObject(view, "dimUseColor", @(useColor), OBJC_ASSOCIATION_RETAIN_NONATOMIC);
    if (!gDimRows) gDimRows = [NSMutableArray array];
    [gDimRows addObject:view];
    [self applyDimNowTo:view];
}

- (void)applyDimNowTo:(UIView *)view {
    BOOL (^provider)(void) = objc_getAssociatedObject(view, "dimProvider");
    if (!provider) return;
    BOOL enabled = provider();
    BOOL useColor = [objc_getAssociatedObject(view, "dimUseColor") boolValue];
    if (useColor && [view isKindOfClass:[UILabel class]]) {
        ((UILabel *)view).textColor = enabled ? flkText() : flkDim();
    } else {
        view.alpha = enabled ? 1.0 : 0.4;
    }
}

- (void)refreshDimRows {
    if (!gDimRows) return;
    NSMutableArray *alive = [NSMutableArray array];
    for (UIView *v in gDimRows) {
        if (!v.window) continue;
        [alive addObject:v];
        [self applyDimNowTo:v];
    }
    gDimRows = alive;
}

- (void)addCheckboxTo:(UIView *)parent
                 atY:(CGFloat *)currentY
            withText:(NSString *)text
          enabledRef:(BOOL *)enabledRef
           isWarning:(BOOL)isWarning {

    CGFloat rowHeight = 46;
    CGFloat switchWidth = 50;
    CGFloat switchHeight = 28;
    CGFloat knobSize = 22;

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

    UILabel *rowLabel = [[UILabel alloc] initWithFrame:CGRectMake(labelX, 0, rowWidth - switchWidth - 20 - warningReserve, rowHeight)];
    rowLabel.text = text;
    rowLabel.textColor = flkText();
    rowLabel.font = fontRegular ? [fontRegular fontWithSize:15] : [UIFont systemFontOfSize:15];
    [row addSubview:rowLabel];
    [self registerDimView:rowLabel useColor:YES];

    UIView *track = [[UIView alloc] initWithFrame:CGRectMake(rowWidth - switchWidth, (rowHeight - switchHeight) / 2, switchWidth, switchHeight)];
    track.backgroundColor = *enabledRef ? (self.panelAccentColor ?: flkTrack()) : (gLightTheme ? flkRGB(214, 214, 221) : flkRGB(52, 52, 58));
    track.layer.cornerRadius = switchHeight / 2;
    track.userInteractionEnabled = NO;
    [row addSubview:track];

    UIView *knob = [[UIView alloc] initWithFrame:CGRectMake(*enabledRef ? (switchWidth - knobSize - 3) : 3, 3, knobSize, knobSize)];
    knob.backgroundColor = UIColor.whiteColor;
    knob.layer.cornerRadius = knobSize / 2;
    knob.layer.shadowColor = UIColor.blackColor.CGColor;
    knob.layer.shadowOpacity = 0.25;
    knob.layer.shadowRadius = 2;
    knob.layer.shadowOffset = CGSizeMake(0, 1);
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

        track.backgroundColor = newValue ? (self.panelAccentColor ?: flkTrack()) : (gLightTheme ? flkRGB(214, 214, 221) : flkRGB(52, 52, 58));
        [UIView animateWithDuration:0.2 animations:^{
            knob.frame = CGRectMake(newValue ? (switchWidth - knobSize - 3) : 3, 3, knobSize, knobSize);
        }];
        [self refreshDimRows];
    }] forControlEvents:UIControlEventTouchUpInside];
    [row addSubview:toggle];

    UIView *line = [[UIView alloc] initWithFrame:CGRectMake(0, rowHeight - 0.5, rowWidth, 0.5)];
    line.backgroundColor = flkLine();
    line.userInteractionEnabled = NO;
    [row addSubview:line];

    *currentY += rowHeight;
}

- (void)addEspCheckboxTo:(UIView *)parent
                     atY:(CGFloat *)currentY
                withText:(NSString *)text
              enabledRef:(BOOL *)enabledRef
               colorRef:(float *)colorRef
              colorName:(NSString *)colorName {

    CGFloat rowHeight = 46;
    CGFloat switchWidth = 50;
    CGFloat switchHeight = 28;
    CGFloat knobSize = 22;
    CGFloat squareSize = 22;
    CGFloat rowWidth = parent.bounds.size.width;

    UIView *row = [[UIView alloc] initWithFrame:CGRectMake(0, *currentY, rowWidth, rowHeight)];
    row.backgroundColor = UIColor.clearColor;
    [parent addSubview:row];

    CGFloat squareX = rowWidth - switchWidth - 18 - squareSize;

    UILabel *rowLabel = [[UILabel alloc] initWithFrame:CGRectMake(0, 0, squareX - 10, rowHeight)];
    rowLabel.text = text;
    rowLabel.textColor = flkText();
    rowLabel.font = fontRegular ? [fontRegular fontWithSize:15] : [UIFont systemFontOfSize:15];
    [row addSubview:rowLabel];
    [self registerDimView:rowLabel useColor:YES];

    UIButton *squareBtn = [UIButton buttonWithType:UIButtonTypeCustom];
    squareBtn.frame = CGRectMake(squareX, (rowHeight - squareSize) / 2, squareSize, squareSize);
    squareBtn.backgroundColor = ESPUIColorFromRGBA(colorRef);
    squareBtn.layer.cornerRadius = 6;
    squareBtn.layer.borderWidth = 1.0;
    squareBtn.layer.borderColor = flkLine().CGColor;
    squareBtn.clipsToBounds = YES;
    [row addSubview:squareBtn];
    [self registerDimView:squareBtn useColor:NO];

    __weak UIButton *weakSquare = squareBtn;
    __weak __typeof__(self) weakSelf = self;
    [squareBtn addAction:[UIAction actionWithHandler:^(__kindof UIAction * _Nonnull _) {
        __strong __typeof__(weakSelf) ss = weakSelf;
        __strong UIButton *sq = weakSquare;
        if (ss && sq) {
            [ss presentEspColorPickerFor:colorRef
                                   title:[NSString stringWithFormat:@"%@ color", colorName]
                                  swatch:sq];
        }
    }] forControlEvents:UIControlEventTouchUpInside];

    UIView *track = [[UIView alloc] initWithFrame:CGRectMake(rowWidth - switchWidth, (rowHeight - switchHeight) / 2, switchWidth, switchHeight)];
    track.backgroundColor = *enabledRef ? (self.panelAccentColor ?: flkTrack()) : (gLightTheme ? flkRGB(214, 214, 221) : flkRGB(52, 52, 58));
    track.layer.cornerRadius = switchHeight / 2;
    track.userInteractionEnabled = NO;
    [row addSubview:track];
    [self registerDimView:track useColor:NO];

    UIView *knob = [[UIView alloc] initWithFrame:CGRectMake(*enabledRef ? (switchWidth - knobSize - 3) : 3, 3, knobSize, knobSize)];
    knob.backgroundColor = UIColor.whiteColor;
    knob.layer.cornerRadius = knobSize / 2;
    knob.layer.shadowColor = UIColor.blackColor.CGColor;
    knob.layer.shadowOpacity = 0.25;
    knob.layer.shadowRadius = 2;
    knob.layer.shadowOffset = CGSizeMake(0, 1);
    knob.userInteractionEnabled = NO;
    [track addSubview:knob];

    UIButton *toggle = [UIButton buttonWithType:UIButtonTypeCustom];
    toggle.frame = CGRectMake(rowWidth - switchWidth - 8, 0, switchWidth + 16, rowHeight);
    toggle.backgroundColor = UIColor.clearColor;
    [toggle addAction:[UIAction actionWithHandler:^(__kindof UIAction * _Nonnull action) {
        BOOL newValue = !(*enabledRef);
        *enabledRef = newValue;
        track.backgroundColor = newValue ? (self.panelAccentColor ?: flkTrack()) : (gLightTheme ? flkRGB(214, 214, 221) : flkRGB(52, 52, 58));
        [UIView animateWithDuration:0.2 animations:^{
            knob.frame = CGRectMake(newValue ? (switchWidth - knobSize - 3) : 3, 3, knobSize, knobSize);
        }];
        [self refreshDimRows];
    }] forControlEvents:UIControlEventTouchUpInside];
    [row addSubview:toggle];

    UIView *line = [[UIView alloc] initWithFrame:CGRectMake(0, rowHeight - 0.5, rowWidth, 0.5)];
    line.backgroundColor = flkLine();
    line.userInteractionEnabled = NO;
    [row addSubview:line];

    *currentY += rowHeight;
}

- (void)closeColorModal {
    if (!colorModalOverlay) return;
    BOOL accentChanged = (colorEditPtr == accentColor);
    UIView *overlay = colorModalOverlay;
    colorModalOverlay = nil;
    colorModalPanel = nil;
    colorSquareView = nil;
    colorHueView = nil;
    colorAlphaView = nil;
    colorSwatchButton = nil;
    colorEditPtr = NULL;
    [overlay removeFromSuperview];
    if (accentChanged) {
        [self reloadAllViews];
    }
}

- (void)handleColorModalTap:(UITapGestureRecognizer *)gesture {
    if (!colorModalOverlay) return;
    CGPoint p = [gesture locationInView:colorModalOverlay];
    if (colorModalPanel && CGRectContainsPoint(colorModalPanel.frame, p)) return;
    [self closeColorModal];
}

- (void)syncColorFromHSV {
    if (!colorEditPtr) return;
    float r, g, b;
    ESPHSVToRGB((float)colorEditHue, (float)colorEditSat, (float)colorEditVal, &r, &g, &b);
    colorEditPtr[0] = r;
    colorEditPtr[1] = g;
    colorEditPtr[2] = b;
    colorEditPtr[3] = (float)colorEditAlpha;

    if (colorSwatchButton) {
        colorSwatchButton.backgroundColor = ESPUIColorFromRGBA(colorEditPtr);
    }
    if (colorEditPtr == accentColor) {
        self.panelAccentColor = [UIColor colorWithRed:colorEditPtr[0] green:colorEditPtr[1] blue:colorEditPtr[2] alpha:1.0];
        panelAccentColor = self.panelAccentColor;
    }
    if (colorSquareView) {
        colorSquareView.hue = colorEditHue;
        colorSquareView.saturation = colorEditSat;
        colorSquareView.value = colorEditVal;
        [colorSquareView setNeedsDisplay];
    }
    if (colorHueView) {
        colorHueView.hue = colorEditHue;
        [colorHueView setNeedsDisplay];
    }
    if (colorAlphaView) {
        colorAlphaView.colorAlpha = colorEditAlpha;
        colorAlphaView.baseColor = [UIColor colorWithRed:r green:g blue:b alpha:1.0];
        [colorAlphaView setNeedsDisplay];
    }
}

- (void)handleColorSquarePan:(UIGestureRecognizer *)gesture {
    if (!colorSquareView) return;
    CGPoint p = [gesture locationInView:colorSquareView];
    CGFloat w = colorSquareView.bounds.size.width;
    CGFloat h = colorSquareView.bounds.size.height;
    if (w <= 0 || h <= 0) return;
    colorEditSat = fmin(fmax(p.x / w, 0.0), 1.0);
    colorEditVal = 1.0 - fmin(fmax(p.y / h, 0.0), 1.0);
    [self syncColorFromHSV];
}

- (void)handleColorStripPan:(UIGestureRecognizer *)gesture {
    UIView *v = gesture.view;
    if (!v || v.bounds.size.height <= 0) return;
    CGPoint p = [gesture locationInView:v];
    CGFloat frac = fmin(fmax(p.y / v.bounds.size.height, 0.0), 1.0);
    if (v == colorHueView) {
        colorEditHue = frac;
    } else {
        colorEditAlpha = 1.0 - frac;
    }
    [self syncColorFromHSV];
}

- (void)copyColorPressed {
    if (!colorEditPtr) return;
    memcpy(g_colorClipboard, colorEditPtr, sizeof(g_colorClipboard));
    g_colorClipboardHas = YES;
}

- (void)pasteColorPressed {
    if (!colorEditPtr || !g_colorClipboardHas) return;
    memcpy(colorEditPtr, g_colorClipboard, sizeof(g_colorClipboard));
    float h, s, v;
    ESPRGBToHSV(colorEditPtr[0], colorEditPtr[1], colorEditPtr[2], &h, &s, &v);
    colorEditHue = h;
    colorEditSat = s;
    colorEditVal = v;
    colorEditAlpha = colorEditPtr[3];
    [self syncColorFromHSV];
}

- (void)addColorPickerTo:(UIView *)parent
                     atY:(CGFloat *)currentY
                withText:(NSString *)text
                colorRef:(float *)colorRef
               withTitle:(NSString *)title {

    CGFloat rowHeight = 46;
    CGFloat squareSize = 22;
    CGFloat rowWidth = parent.bounds.size.width;

    UIView *row = [[UIView alloc] initWithFrame:CGRectMake(0, *currentY, rowWidth, rowHeight)];
    row.backgroundColor = UIColor.clearColor;
    [parent addSubview:row];

    UILabel *rowLabel = [[UILabel alloc] initWithFrame:CGRectMake(0, 0, rowWidth - squareSize - 12, rowHeight)];
    rowLabel.text = text;
    rowLabel.textColor = flkText();
    rowLabel.font = fontRegular ? [fontRegular fontWithSize:15] : [UIFont systemFontOfSize:15];
    [row addSubview:rowLabel];
    [self registerDimView:rowLabel useColor:YES];

    UIButton *squareBtn = [UIButton buttonWithType:UIButtonTypeCustom];
    squareBtn.frame = CGRectMake(rowWidth - squareSize, (rowHeight - squareSize) / 2, squareSize, squareSize);
    squareBtn.backgroundColor = ESPUIColorFromRGBA(colorRef);
    squareBtn.layer.cornerRadius = 6;
    squareBtn.layer.borderWidth = 1.0;
    squareBtn.layer.borderColor = flkLine().CGColor;
    squareBtn.clipsToBounds = YES;
    [row addSubview:squareBtn];
    [self registerDimView:squareBtn useColor:NO];

    __weak UIButton *weakSquare = squareBtn;
    __weak __typeof__(self) weakSelf = self;
    [squareBtn addAction:[UIAction actionWithHandler:^(__kindof UIAction * _Nonnull _) {
        __strong __typeof__(weakSelf) ss = weakSelf;
        __strong UIButton *sq = weakSquare;
        if (ss && sq) {
            [ss presentEspColorPickerFor:colorRef title:title swatch:sq];
        }
    }] forControlEvents:UIControlEventTouchUpInside];

    UIView *line = [[UIView alloc] initWithFrame:CGRectMake(0, rowHeight - 0.5, rowWidth, 0.5)];
    line.backgroundColor = flkLine();
    line.userInteractionEnabled = NO;
    [row addSubview:line];

    *currentY += rowHeight;
}

- (void)presentEspColorPickerFor:(float *)colorRef title:(NSString *)title swatch:(UIButton *)swatch {
    [self closeColorModal];

    colorEditPtr = colorRef;
    colorSwatchButton = swatch;
    float h, s, v;
    ESPRGBToHSV(colorRef[0], colorRef[1], colorRef[2], &h, &s, &v);
    colorEditHue = h;
    colorEditSat = s;
    colorEditVal = v;
    colorEditAlpha = colorRef[3];

    UIView *overlay = [[UIView alloc] initWithFrame:self.view.bounds];
    overlay.backgroundColor = [UIColor colorWithWhite:0 alpha:0.22];
    overlay.tag = 777001;
    [self.view addSubview:overlay];
    colorModalOverlay = overlay;

    UITapGestureRecognizer *tap = [[UITapGestureRecognizer alloc] initWithTarget:self action:@selector(handleColorModalTap:)];
    [overlay addGestureRecognizer:tap];

    CGFloat panelW = 254, panelH = 352;
    UIView *panel = [[UIView alloc] initWithFrame:CGRectMake((overlay.bounds.size.width - panelW) / 2,
                                                             (overlay.bounds.size.height - panelH) / 2,
                                                             panelW, panelH)];
    panel.backgroundColor = flkColor();
    panel.layer.cornerRadius = 12;
    panel.layer.borderWidth = 0.5;
    panel.layer.borderColor = flkLine().CGColor;
    panel.clipsToBounds = YES;
    [overlay addSubview:panel];
    colorModalPanel = panel;

    UILabel *titleLabel = [[UILabel alloc] initWithFrame:CGRectMake(14, 12, panelW - 28, 20)];
    titleLabel.text = title;
    titleLabel.textColor = flkText();
    titleLabel.font = fontSemiBold ? [fontSemiBold fontWithSize:14] : [UIFont systemFontOfSize:14 weight:UIFontWeightSemibold];
    [panel addSubview:titleLabel];

    _ESPHSVSquareView *square = [[_ESPHSVSquareView alloc] initWithFrame:CGRectMake(14, 44, 158, 200)];
    square.hue = colorEditHue;
    square.saturation = colorEditSat;
    square.value = colorEditVal;
    square.layer.cornerRadius = 6;
    square.layer.masksToBounds = YES;
    [panel addSubview:square];
    colorSquareView = square;

    UIPanGestureRecognizer *squarePan = [[UIPanGestureRecognizer alloc] initWithTarget:self action:@selector(handleColorSquarePan:)];
    squarePan.cancelsTouchesInView = NO;
    [square addGestureRecognizer:squarePan];
    UITapGestureRecognizer *squareTap = [[UITapGestureRecognizer alloc] initWithTarget:self action:@selector(handleColorSquarePan:)];
    [square addGestureRecognizer:squareTap];

    _ESPStripView *hueView = [[_ESPStripView alloc] initWithFrame:CGRectMake(180, 44, 26, 200)];
    hueView.mode = 0;
    hueView.hue = colorEditHue;
    hueView.layer.cornerRadius = 6;
    hueView.layer.masksToBounds = YES;
    [panel addSubview:hueView];
    colorHueView = hueView;

    UIPanGestureRecognizer *huePan = [[UIPanGestureRecognizer alloc] initWithTarget:self action:@selector(handleColorStripPan:)];
    huePan.cancelsTouchesInView = NO;
    [hueView addGestureRecognizer:huePan];
    UITapGestureRecognizer *hueTap = [[UITapGestureRecognizer alloc] initWithTarget:self action:@selector(handleColorStripPan:)];
    [hueView addGestureRecognizer:hueTap];

    _ESPStripView *alphaView = [[_ESPStripView alloc] initWithFrame:CGRectMake(214, 44, 26, 200)];
    alphaView.mode = 1;
    alphaView.colorAlpha = colorEditAlpha;
    alphaView.baseColor = ESPUIColorFromRGBA(colorRef);
    alphaView.layer.cornerRadius = 6;
    alphaView.layer.masksToBounds = YES;
    [panel addSubview:alphaView];
    colorAlphaView = alphaView;

    UIPanGestureRecognizer *alphaPan = [[UIPanGestureRecognizer alloc] initWithTarget:self action:@selector(handleColorStripPan:)];
    alphaPan.cancelsTouchesInView = NO;
    [alphaView addGestureRecognizer:alphaPan];
    UITapGestureRecognizer *alphaTap = [[UITapGestureRecognizer alloc] initWithTarget:self action:@selector(handleColorStripPan:)];
    [alphaView addGestureRecognizer:alphaTap];

    NSArray<NSString *> *buttonTitles = @[@"Copy", @"Paste"];
    for (int i = 0; i < 2; i++) {
        UIButton *btn = [UIButton buttonWithType:UIButtonTypeCustom];
        btn.frame = CGRectMake(14, 256 + i * 46, panelW - 28, 38);
        btn.backgroundColor = flkCard();
        btn.layer.cornerRadius = 9;
        btn.clipsToBounds = YES;
        [btn setTitle:buttonTitles[i] forState:UIControlStateNormal];
        [btn setTitleColor:flkText() forState:UIControlStateNormal];
        btn.titleLabel.font = fontRegular ? [fontRegular fontWithSize:14] : [UIFont systemFontOfSize:14];
        SEL sel = (i == 0) ? @selector(copyColorPressed) : @selector(pasteColorPressed);
        [btn addTarget:self action:sel forControlEvents:UIControlEventTouchUpInside];
        [panel addSubview:btn];
    }

    overlay.alpha = 0.0;
    panel.transform = CGAffineTransformMakeScale(0.94, 0.94);
    [UIView animateWithDuration:0.2 animations:^{
        overlay.alpha = 1.0;
        panel.transform = CGAffineTransformIdentity;
    }];
}

- (void)addActionButtonTo:(UIView *)parent
                      atY:(CGFloat *)currentY
                 withIcon:(UIImage *)icon
                 iconTint:(UIColor *)iconTint
                     text:(NSString *)text
              actionBlock:(void (^)(void))action {

    CGFloat height = 46;
    CGFloat width = parent.bounds.size.width;

    UIView *button = [[UIView alloc] initWithFrame:CGRectMake(0, *currentY, width, height)];
    button.backgroundColor = flkCard();
    button.layer.cornerRadius = 12;
    button.clipsToBounds = YES;
    [parent addSubview:button];

    CGFloat iconSize = 18;
    if (icon) {
        UIImageView *iconView = [[UIImageView alloc] initWithImage:[icon imageWithRenderingMode:UIImageRenderingModeAlwaysTemplate]];
        iconView.tintColor = iconTint ?: self.panelAccentColor;
        iconView.frame = CGRectMake(14, (height - iconSize) / 2, iconSize, iconSize);
        iconView.contentMode = UIViewContentModeScaleAspectFit;
        [button addSubview:iconView];
    }

    UILabel *buttonLabel = [[UILabel alloc] initWithFrame:CGRectMake(14 + iconSize + 10, 0, width - (14 + iconSize + 10 + 32), height)];
    buttonLabel.text = text;
    buttonLabel.textColor = flkText();
    buttonLabel.font = fontRegular ? [fontRegular fontWithSize:15] : [UIFont systemFontOfSize:15];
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

- (void)addInfoRowTo:(UIView *)parent
                 atY:(CGFloat *)currentY
               title:(NSString *)titleText
               value:(NSString *)valueText
              action:(void (^)(void))action {

    CGFloat rowHeight = 46;
    CGFloat width = parent.bounds.size.width;

    UIView *row = [[UIView alloc] initWithFrame:CGRectMake(0, *currentY, width, rowHeight)];
    row.backgroundColor = UIColor.clearColor;
    [parent addSubview:row];

    UIFont *titleFont = fontRegular ? [fontRegular fontWithSize:15] : [UIFont systemFontOfSize:15];
    UIFont *valueFont = action
        ? (fontSemiBold ? [fontSemiBold fontWithSize:14] : [UIFont systemFontOfSize:14 weight:UIFontWeightSemibold])
        : (fontRegular ? [fontRegular fontWithSize:14] : [UIFont systemFontOfSize:14]);

    UILabel *t = [[UILabel alloc] initWithFrame:CGRectMake(0, 0, width * 0.42, rowHeight)];
    t.text = titleText;
    t.font = titleFont;
    t.textColor = flkText();
    [row addSubview:t];

    UILabel *v = [[UILabel alloc] initWithFrame:CGRectMake(width * 0.42, 0, width * 0.58, rowHeight)];
    v.text = valueText;
    v.textAlignment = NSTextAlignmentRight;
    v.font = valueFont;
    v.textColor = action ? self.panelAccentColor : flkSub();
    v.adjustsFontSizeToFitWidth = YES;
    v.minimumScaleFactor = 0.75;
    [row addSubview:v];

    if (action) {
        UIButton *tap = [UIButton buttonWithType:UIButtonTypeCustom];
        tap.frame = row.bounds;
        tap.backgroundColor = UIColor.clearColor;
        [tap addAction:[UIAction actionWithHandler:^(__kindof UIAction * _Nonnull _) {
            action();
        }] forControlEvents:UIControlEventTouchUpInside];
        [row addSubview:tap];
    }

    UIView *line = [[UIView alloc] initWithFrame:CGRectMake(0, rowHeight - 0.5, width, 0.5)];
    line.backgroundColor = flkLine();
    line.userInteractionEnabled = NO;
    [row addSubview:line];

    *currentY += rowHeight;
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
    CGFloat thumbRadius = 9.0;
    CGFloat trackHeight = 5.0;

    UILabel *sliderLabel = [[UILabel alloc] initWithFrame:CGRectMake(0, *currentY, sliderWidth, 22)];
    sliderLabel.font = fontRegular ? [fontRegular fontWithSize:15] : [UIFont systemFontOfSize:15];
    sliderLabel.textColor = flkText();
    [parent addSubview:sliderLabel];
    [self registerDimView:sliderLabel useColor:NO];
    *currentY += 24;

    UIView *sliderContainer = [[UIView alloc] initWithFrame:CGRectMake(0, *currentY, sliderWidth, sliderHeight)];
    sliderContainer.backgroundColor = UIColor.clearColor;
    [parent addSubview:sliderContainer];
    [self registerDimView:sliderContainer useColor:NO];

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

        NSString *unit = @"×";
        if ([text rangeOfString:@"Prob" options:NSCaseInsensitiveSearch].location != NSNotFound) {
            unit = @"%";
        } else if (max >= 360.0f) {
            unit = @"°";
        } else if (max >= 100.0f) {
            unit = @"m";
        }
        NSString *valueStr = [NSString stringWithFormat:@"%.1f%@", value, unit];
        NSString *newLabel = [NSString stringWithFormat:@"%@ %@", text, valueStr];
        NSMutableAttributedString *newAttr = [[NSMutableAttributedString alloc] initWithString:newLabel];
        NSRange r = [newLabel rangeOfString:valueStr];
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

    CGFloat padding = 0, rowHeight = 44, spacing = 4, titleHeight = 18;
    CGFloat width = parent.bounds.size.width;

    UILabel *titleLabel = [[UILabel alloc] initWithFrame:CGRectMake(padding, *currentY, width, titleHeight)];
    titleLabel.text = title;
    titleLabel.textColor = flkSub();
    titleLabel.font = fontRegular ? [fontRegular fontWithSize:13] : [UIFont systemFontOfSize:13];
    [parent addSubview:titleLabel];
    [self registerDimView:titleLabel useColor:NO];
    *currentY += titleHeight + spacing;

    UIView *container = [[UIView alloc] initWithFrame:CGRectMake(padding, *currentY, width, rowHeight)];
    container.backgroundColor = flkCard();
    container.layer.cornerRadius = 12;
    container.clipsToBounds = YES;
    [parent addSubview:container];
    [self registerDimView:container useColor:NO];

    BOOL hasWarn = [warnings[*selectedIndex] boolValue];
    CGFloat iconSize = 16;
    CGFloat iconPadding = 14;
    CGFloat labelStartX = hasWarn ? (iconPadding + iconSize + 6) : 14;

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

    UILabel *comboLabel = [[UILabel alloc] initWithFrame:CGRectMake(labelStartX, 0, width - labelStartX - 40, rowHeight)];
    comboLabel.text = options[*selectedIndex];
    comboLabel.textColor = flkText();
    comboLabel.font = fontRegular ? [fontRegular fontWithSize:15] : [UIFont systemFontOfSize:15];
    comboLabel.tag = 9001;
    comboLabel.userInteractionEnabled = NO;
    [container addSubview:comboLabel];

    UIImageView *arrowIcon = [[UIImageView alloc] initWithImage:[arrowDown imageWithRenderingMode:UIImageRenderingModeAlwaysTemplate]];
    arrowIcon.tintColor = self.panelAccentColor;
    arrowIcon.frame = CGRectMake(width - 30, (rowHeight - 16) / 2, 16, 16);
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

    CGFloat itemHeight = 42;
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
        item.titleLabel.font = fontRegular ? [fontRegular fontWithSize:15] : [UIFont systemFontOfSize:15];
        item.contentHorizontalAlignment = UIControlContentHorizontalAlignmentLeft;
        item.titleEdgeInsets = UIEdgeInsetsMake(0, 14, 0, 0);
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
            UIView *divider = [[UIView alloc] initWithFrame:CGRectMake(14, (i + 1) * itemHeight - 0.5, width - 28, 0.5)];
            divider.backgroundColor = flkLine();
            [scrollView addSubview:divider];
        }
    }

    UIView *scrollContainer = [[UIView alloc] initWithFrame:CGRectZero];
    scrollContainer.clipsToBounds = YES;
    scrollContainer.layer.cornerRadius = 12;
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

    [self addCheckboxTo:container atY:&y withText:LocalizedStringObjC(ENCRYPT_NS("Aimbot")) enabledRef:&Aimbot isWarning:NO];

    gDimProvider = ^BOOL { return Aimbot || SilentAim; };
    [self addCheckboxTo:container atY:&y withText:LocalizedStringObjC(ENCRYPT_NS("Show FOV Circle")) enabledRef:&Fov isWarning:NO];
    [self addColorPickerTo:container atY:&y withText:LocalizedStringObjC(ENCRYPT_NS("FOV Color")) colorRef:fovColor withTitle:LocalizedStringObjC(ENCRYPT_NS("FOV Color"))];

    static int ignoreTypesIndex = 0;
    ignoreTypesIndex = (IgnoreBots ? 1 : 0) + (IgnoreKnocked ? 2 : 0) + (OnlyVisibleEnemies ? 4 : 0);
    [self addComboBoxTo:container
                   atY:&y
             withTitle:LocalizedStringObjC(ENCRYPT_NS("Ignore Types"))
               options:@[
                   LocalizedStringObjC(ENCRYPT_NS("None")),
                   LocalizedStringObjC(ENCRYPT_NS("Bots")),
                   LocalizedStringObjC(ENCRYPT_NS("Knocked")),
                   LocalizedStringObjC(ENCRYPT_NS("Bots + Knocked")),
                   LocalizedStringObjC(ENCRYPT_NS("Invisible")),
                   LocalizedStringObjC(ENCRYPT_NS("Bots + Invisible")),
                   LocalizedStringObjC(ENCRYPT_NS("Knocked + Invisible")),
                   LocalizedStringObjC(ENCRYPT_NS("All"))
               ]
         selectedIndex:&ignoreTypesIndex
           hasWarning:@[@0, @0, @0, @0, @0, @0, @0, @0]
                action:^(int newIndex) {
                    IgnoreBots = (newIndex & 1) != 0;
                    IgnoreKnocked = (newIndex & 2) != 0;
                    OnlyVisibleEnemies = (newIndex & 4) != 0;
                }];
    y += 6;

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
            [warnings addObject:@0];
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

    [self addCheckboxTo:container atY:&y withText:LocalizedStringObjC(ENCRYPT_NS("Silent Aim")) enabledRef:&SilentAim isWarning:NO];

    struct {
        NSString *key;
        float *ref;
        float min;
        float max;
    } sliders[] = {
        { ENCRYPT_NS("FOV"), &AimbotFOV, 1.0f, 360.0f },
        { ENCRYPT_NS("Max Distance"), &AimDis, 10.0f, 150.0f },
        { ENCRYPT_NS("Aim Speed"), &AimSpeed, 0.05f, 1.0f },
        { ENCRYPT_NS("Aim Probability"), &AimProb, 1.0f, 100.0f }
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

    gDimProvider = nil;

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

    y += 4;
    [self addSectionHeaderTo:container atY:&y withText:@"Draw"];
    gDimProvider = ^BOOL { return enableESP; };
    [self addEspCheckboxTo:container atY:&y withText:LocalizedStringObjC(ENCRYPT_NS("ESP Boxes")) enabledRef:&ESPBox colorRef:espBoxColor colorName:@"Box"];
    [self addEspCheckboxTo:container atY:&y withText:LocalizedStringObjC(ENCRYPT_NS("ESP Lines")) enabledRef:&ESPLine colorRef:espLineColor colorName:@"Line"];
    [self addEspCheckboxTo:container atY:&y withText:LocalizedStringObjC(ENCRYPT_NS("ESP Name")) enabledRef:&ESPName colorRef:espNameColor colorName:@"Name"];
    [self addEspCheckboxTo:container atY:&y withText:LocalizedStringObjC(ENCRYPT_NS("ESP Distance")) enabledRef:&ESPDistance colorRef:espDistanceColor colorName:@"Distance"];
    [self addEspCheckboxTo:container atY:&y withText:LocalizedStringObjC(ENCRYPT_NS("ESP Health")) enabledRef:&ESPHealth colorRef:espHealthColor colorName:@"Health"];
    [self addEspCheckboxTo:container atY:&y withText:LocalizedStringObjC(ENCRYPT_NS("ESP Skeleton")) enabledRef:&ESPSkeleton colorRef:espSkeletonColor colorName:@"Skeleton"];
    [self addEspCheckboxTo:container atY:&y withText:LocalizedStringObjC(ENCRYPT_NS("Enemies Count")) enabledRef:&ESPCount colorRef:espCountColor colorName:@"Count"];
    gDimProvider = nil;

    y += 6;
    [self addSliderTo:container atY:&y withText:LocalizedStringObjC(ENCRYPT_NS("Count Size")) valueRef:&espCountSize min:10.0f max:40.0f onChange:nil];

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
    [self addSectionHeaderTo:container atY:&y withText:LocalizedStringObjC(ENCRYPT_NS("Weapon"))];
    [self addCheckboxTo:container atY:&y withText:LocalizedStringObjC(ENCRYPT_NS("Fast Weapon Swap")) enabledRef:&swapweapon isWarning:NO];

    y += 4;
    [self addSectionHeaderTo:container atY:&y withText:LocalizedStringObjC(ENCRYPT_NS("Aim Assist"))];
    [self addCheckboxTo:container atY:&y withText:LocalizedStringObjC(ENCRYPT_NS("Silent Aim")) enabledRef:&SilentAim isWarning:NO];
    [self addSliderTo:container atY:&y withText:LocalizedStringObjC(ENCRYPT_NS("Aim Probability")) valueRef:&AimProb min:1.0f max:100.0f onChange:nil];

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
    __weak __typeof__(self) weakSelfMisc = self;
    UIScrollView *scroll = [[UIScrollView alloc] initWithFrame:CGRectMake(0, startY, parent.bounds.size.width, parent.bounds.size.height - startY)];
    scroll.backgroundColor = UIColor.clearColor;
    scroll.showsVerticalScrollIndicator = NO;
    [parent addSubview:scroll];

    UIView *container = [[UIView alloc] initWithFrame:CGRectMake(18, 0, parent.bounds.size.width - 36, 1)];
    container.backgroundColor = UIColor.clearColor;
    [scroll addSubview:container];

    CGFloat y = 0;
    [self addSectionHeaderTo:container atY:&y withText:LocalizedStringObjC(ENCRYPT_NS("General"))];
    [self addActionButtonTo:container
                       atY:&y
                  withIcon:iconRestore
                  iconTint:self.panelAccentColor
                      text:LocalizedStringObjC(ENCRYPT_NS("Reset Guest"))
               actionBlock:^{ PanelPresentGuestReset(self); }];
    [self addActionButtonTo:container
                       atY:&y
                  withIcon:iconAccount
                  iconTint:self.panelAccentColor
                      text:LocalizedStringObjC(ENCRYPT_NS("Telegram Channel"))
               actionBlock:^{ PanelOpenChannel(); }];

    y += 4;
    [self addSectionHeaderTo:container atY:&y withText:LocalizedStringObjC(ENCRYPT_NS("Configuration"))];
    [self addActionButtonTo:container
                       atY:&y
                  withIcon:iconSave
                  iconTint:self.panelAccentColor
                      text:LocalizedStringObjC(ENCRYPT_NS("Save Changes"))
               actionBlock:^{
                   __strong __typeof__(weakSelfMisc) ss = weakSelfMisc;
                   if (ss) [ss saveSettings];
               }];
    [self addActionButtonTo:container
                       atY:&y
                  withIcon:iconRestore
                  iconTint:self.panelAccentColor
                      text:LocalizedStringObjC(ENCRYPT_NS("Restore Defaults"))
               actionBlock:^{
                   __strong __typeof__(weakSelfMisc) ss = weakSelfMisc;
                   if (ss) {
                       [ss resetSettingsToDefaults];
                       headerNeedsLanguageRefresh = YES;
                       [ss applyTheme];
                   }
               }];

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

    [self addColorPickerTo:container atY:&y withText:LocalizedStringObjC(ENCRYPT_NS("Accent Color")) colorRef:accentColor withTitle:LocalizedStringObjC(ENCRYPT_NS("Accent Color"))];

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
                       [ss applyTheme];
                   }
               }];

    container.frame = CGRectMake(18, 0, parent.bounds.size.width - 36, y);
    scroll.contentSize = CGSizeMake(parent.bounds.size.width, y + 10);
}

- (void)buildAccountViewInto:(UIView *)parent startY:(CGFloat)startY {
    PanelVerifyIdentity();
    UIScrollView *scroll = [[UIScrollView alloc] initWithFrame:CGRectMake(0, startY, parent.bounds.size.width, parent.bounds.size.height - startY)];
    scroll.backgroundColor = UIColor.clearColor;
    scroll.showsVerticalScrollIndicator = NO;
    [parent addSubview:scroll];

    UIView *container = [[UIView alloc] initWithFrame:CGRectMake(18, 0, parent.bounds.size.width - 36, 1)];
    container.backgroundColor = UIColor.clearColor;
    [scroll addSubview:container];

    CGFloat y = 0;
    UILabel* label=[[UILabel alloc] initWithFrame:CGRectMake(0,y,container.bounds.size.width,80)];
    label.text=[NSString stringWithFormat:@"%s\nOB56 · LOCAL MODE · NO API\n%@",PanelTitle(),OB56RuntimeReady() ? @"Matching game binary loaded" : @"Waiting for matching OB56 binary"];
    label.font=fontRegular ?: [UIFont systemFontOfSize:14];
    label.textColor=self.panelAccentColor; label.numberOfLines=0;
    [container addSubview:label];
    y += 90;
    [self addActionButtonTo:container atY:&y withIcon:iconAccount iconTint:self.panelAccentColor text:LocalizedStringObjC(ENCRYPT_NS("Telegram Channel")) actionBlock:^{PanelOpenChannel();}];

    y += 8;
    [self addSectionHeaderTo:container atY:&y withText:LocalizedStringObjC(ENCRYPT_NS("About"))];

    NSString *gameVersion = (g_savedVersionName.size() > 0)
        ? [NSString stringWithUTF8String:g_savedVersionName.c_str()]
        : @"OB56";
    NSString *productName = [NSString stringWithUTF8String:PanelTitle()];

    [self addInfoRowTo:container atY:&y title:LocalizedStringObjC(ENCRYPT_NS("Creator")) value:@"Didier Xit" action:nil];
    [self addInfoRowTo:container atY:&y title:LocalizedStringObjC(ENCRYPT_NS("Game Version")) value:gameVersion action:nil];
    [self addInfoRowTo:container atY:&y title:LocalizedStringObjC(ENCRYPT_NS("Product")) value:productName action:nil];
    [self addInfoRowTo:container atY:&y title:@"Telegram" value:@"t.me/didierxit7" action:^{
        NSURL *url = [NSURL URLWithString:[NSString stringWithUTF8String:PanelChannel()]];
        [UIApplication.sharedApplication openURL:url options:@{} completionHandler:nil];
    }];
    [self addInfoRowTo:container atY:&y title:LocalizedStringObjC(ENCRYPT_NS("Group")) value:@"t.me/primexios" action:^{
        NSURL *url = [NSURL URLWithString:@"https://t.me/primexios"];
        [UIApplication.sharedApplication openURL:url options:@{} completionHandler:nil];
    }];

    container.frame = CGRectMake(18, 0, parent.bounds.size.width - 36, y);
    scroll.contentSize = CGSizeMake(parent.bounds.size.width, y + 10);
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

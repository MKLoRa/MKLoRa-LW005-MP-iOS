//
//  MKMPAboutModel.m
//  MKLoRaWAN-MP
//

#import "MKMPAboutModel.h"

#import "MKMacroDefines.h"

@implementation MKMPAboutModel

@synthesize appName = _appName;

@synthesize appVersionLabel = _appVersionLabel;

@synthesize firmwareLabel = _firmwareLabel;

- (NSString *)appName {
    return @"LW005-MP";
}

- (NSString *)appVersionLabel {
    return [@"APP Version:" stringByAppendingString:kAppVersion];
}

- (NSString *)firmwareLabel {
    return @"FW Version:V1.0";
}

- (UIImage *)aboutIcon {
    return LOADICON(@"MKLoRaWAN-MP", @"MKMPAboutModel", @"mp_aboutIcon.png");
}

- (UIImage *)bottomIcon {
    return LOADICON(@"MKLoRaWAN-MP", @"MKMPAboutModel", @"mp_aboutBottomIcon.png");
}

@end

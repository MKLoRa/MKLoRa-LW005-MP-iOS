//
//  MKMPUpdateModel.m
//  MKLoRaWAN-MP
//

#import "MKMPUpdateModel.h"

#import "MKMPCentralManager.h"

@implementation MKMPUpdateModel

- (BOOL)mk_lora_update_useDFUWapper {
    return NO;
}

- (CBPeripheral *)mk_lora_update_peripheral {
    return [MKMPCentralManager shared].peripheral;
}

- (void)mk_lora_update_centralManagerDealloc {
    [MKMPCentralManager sharedDealloc];
}

- (NSString *)mk_lora_update_startDfuNotificationName {
    return @"mk_mp_startDfuProcessNotification";
}

- (void)mk_lora_update_cleanUpAfterUpdate {
    [MKMPCentralManager sharedDealloc];
    [[NSNotificationCenter defaultCenter] postNotificationName:@"mk_mp_centralDeallocNotification" object:nil];
}

@end

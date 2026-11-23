//
//  MKAIUpdateModel.m
//  MKLoRaWAN-AI
//
//  Created by aa on 2026/11/23.
//  Copyright © 2026 aadyx2007@163.com. All rights reserved.
//

#import "MKAIUpdateModel.h"

#import "MKAICentralManager.h"

@implementation MKAIUpdateModel

- (BOOL)mk_lora_update_useDFUWapper {
    return NO;
}

- (CBPeripheral *)mk_lora_update_peripheral {
    return [MKAICentralManager shared].peripheral;
}

- (NSString *)mk_lora_update_startDfuNotificationName {
    return @"mk_ai_startDfuProcessNotification";
}

- (void)mk_lora_update_centralManagerDealloc {
    [MKAICentralManager sharedDealloc];
}

- (void)mk_lora_update_cleanUpAfterUpdate {
    [MKAICentralManager sharedDealloc];
    [[NSNotificationCenter defaultCenter] postNotificationName:@"mk_ai_centralDeallocNotification" object:nil];
}

@end

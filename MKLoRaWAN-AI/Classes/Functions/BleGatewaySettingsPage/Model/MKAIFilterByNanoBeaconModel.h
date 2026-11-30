//
//  MKAIFilterByNanoBeaconModel.h
//  MKLoRaWAN-AI_Example
//
//  Created by aa on 2026/11/23.
//  Copyright © 2026 aadyx2007@163.com. All rights reserved.
//

#import <Foundation/Foundation.h>

#import "MKFilterByNanoProtocol.h"

NS_ASSUME_NONNULL_BEGIN

@interface MKAIFilterByNanoBeaconModel : NSObject<MKFilterByNanoProtocol>

@property (nonatomic, copy)NSString *pageTitle;

@property (nonatomic, assign)BOOL isOn;

/// 0: All  1:Normal Adv Type   2:Trigger Adv Type
@property (nonatomic, assign)NSInteger advType;

/// 0: All  1:No Alarm   2:Cut-off Alarm    3:Button Alarm  4:Button Alarm and Cut-off Alarm
@property (nonatomic, assign)NSInteger triggerStatus;

- (void)readDataWithSucBlock:(void (^)(void))sucBlock failedBlock:(void (^)(NSError *error))failedBlock;

- (void)configDataWithSucBlock:(void (^)(void))sucBlock failedBlock:(void (^)(NSError *error))failedBlock;

@end

NS_ASSUME_NONNULL_END

//
//  MKAIAxisSettingModel.h
//  MKLoRaWAN-AI_Example
//
//  Created by aa on 2026/3/18.
//  Copyright © 2026 lovexiaoxia. All rights reserved.
//

#import <Foundation/Foundation.h>

NS_ASSUME_NONNULL_BEGIN

@interface MKAIAxisSettingModel : NSObject

@property (nonatomic, copy)NSString *wakeupThreshold;

@property (nonatomic, copy)NSString *wakeupDuration;

@property (nonatomic, copy)NSString *motionThreshold;

@property (nonatomic, copy)NSString *motionDuration;

- (void)readWithSucBlock:(void (^)(void))sucBlock failedBlock:(void (^)(NSError *error))failedBlock;

- (void)configWithSucBlock:(void (^)(void))sucBlock failedBlock:(void (^)(NSError *error))failedBlock;


@end

NS_ASSUME_NONNULL_END

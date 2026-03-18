//
//  MKAIOnOffSettingsModel.h
//  MKLoRaWAN-AI_Example
//
//  Created by aa on 2022/11/4.
//  Copyright © 2022 aadyx2007@163.com. All rights reserved.
//

#import <Foundation/Foundation.h>

NS_ASSUME_NONNULL_BEGIN

@interface MKAIOnOffSettingsModel : NSObject

/// 0:Continuous approach  1:Multiple approaches
@property (nonatomic, assign)NSInteger onOffMethod;

@property (nonatomic, assign)BOOL offByButton;

@property (nonatomic, assign)BOOL shutDownPayload;

@property (nonatomic, assign)BOOL autoPowerOn;

- (void)readDataWithSucBlock:(void (^)(void))sucBlock failedBlock:(void (^)(NSError *error))failedBlock;

- (void)configDataWithSucBlock:(void (^)(void))sucBlock failedBlock:(void (^)(NSError *error))failedBlock;

@end

NS_ASSUME_NONNULL_END

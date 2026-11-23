//
//  MKAITimingReportSettingModel.h
//  MKLoRaWAN-AF_Example
//
//  Created by aa on 2026/3/17.
//  Copyright © 2026 lovexiaoxia. All rights reserved.
//

#import <Foundation/Foundation.h>

#import "MKAISDKNormalDefines.h"
#import "MKLoRaTimingReportSettingPageProtocol.h"

NS_ASSUME_NONNULL_BEGIN

@interface MKAITimingReportSettingTimePointModel : NSObject<mk_ai_timingModeReportingTimePointProtocol>

/// 0~23
@property (nonatomic, assign)NSInteger hour;

/// 0 ~ 59
@property (nonatomic, assign)NSInteger minuteGear;

@end

@interface MKAITimingReportSettingModel : NSObject <MKLoRaTimingReportSettingPageProtocol>

@property (nonatomic, strong)NSArray <MKAITimingReportSettingTimePointModel *>*pointList;

- (void)readDataWithSucBlock:(void (^)(void))sucBlock failedBlock:(void (^)(NSError *error))failedBlock;

- (void)configData:(NSArray <MKAITimingReportSettingTimePointModel *>*)pointList
          sucBlock:(void (^)(void))sucBlock
       failedBlock:(void (^)(NSError *error))failedBlock;

@end

NS_ASSUME_NONNULL_END

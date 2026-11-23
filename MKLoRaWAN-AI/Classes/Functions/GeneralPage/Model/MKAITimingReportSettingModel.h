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

@interface MKAITimingReportSettingTimePointModel : MKLoRaTimingReportSettingTimePointModel<mk_ai_timingModeReportingTimePointProtocol>

@end

@interface MKAITimingReportSettingModel : NSObject <MKLoRaTimingReportSettingPageProtocol>

@property (nonatomic, strong)NSArray <MKLoRaTimingReportSettingTimePointModel *>*pointList;

- (void)readDataWithSucBlock:(void (^)(void))sucBlock failedBlock:(void (^)(NSError *error))failedBlock;

- (void)configData:(NSArray <MKAITimingReportSettingTimePointModel *>*)pointList
          sucBlock:(void (^)(void))sucBlock
       failedBlock:(void (^)(NSError *error))failedBlock;

@end

NS_ASSUME_NONNULL_END

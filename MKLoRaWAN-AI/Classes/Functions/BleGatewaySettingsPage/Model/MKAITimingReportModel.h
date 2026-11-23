//
//  MKAITimingReportModel.h
//  MKLoRaWAN-AI_Example
//
//  Created by aa on 2022/10/24.
//  Copyright © 2022 aadyx2007@163.com. All rights reserved.
//

#import <Foundation/Foundation.h>

#import "MKAIScanTimePointModel.h"
#import "MKLoRaTimingReportPageProtocol.h"

NS_ASSUME_NONNULL_BEGIN

@interface MKAITimingReportModel : NSObject <MKLoRaTimingReportPageProtocol>

@property (nonatomic, copy)NSString *duration;

@property (nonatomic, strong)NSArray <MKAIScanTimePointModel *>*scanPointList;

@property (nonatomic, strong)NSArray <MKAIScanTimePointModel *>*reportPointList;

- (void)readDataWithSucBlock:(void (^)(void))sucBlock failedBlock:(void (^)(NSError *error))failedBlock;

- (void)configScanPointList:(NSArray <MKAIScanTimePointModel *>*)scanList
            reportPointList:(NSArray <MKAIScanTimePointModel *>*)reportList
                   sucBlock:(void (^)(void))sucBlock
                failedBlock:(void (^)(NSError *error))failedBlock;

@end

NS_ASSUME_NONNULL_END

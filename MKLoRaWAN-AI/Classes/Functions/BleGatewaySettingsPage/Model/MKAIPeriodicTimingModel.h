//
//  MKAIPeriodicTimingModel.h
//  MKLoRaWAN-AI_Example
//
//  Created by aa on 2022/10/24.
//  Copyright © 2022 aadyx2007@163.com. All rights reserved.
//

#import <Foundation/Foundation.h>

#import "MKAIScanTimePointModel.h"
#import "MKLoRaPeriodicTimingPageProtocol.h"

NS_ASSUME_NONNULL_BEGIN

@interface MKAIPeriodicTimingModel : NSObject <MKLoRaPeriodicTimingPageProtocol>

@property (nonatomic, copy)NSString *duration;

@property (nonatomic, copy)NSString *interval;

@property (nonatomic, strong)NSArray <MKLoRaScanTimePointModel *>*pointList;

- (void)readDataWithSucBlock:(void (^)(void))sucBlock failedBlock:(void (^)(NSError *error))failedBlock;

- (void)configData:(NSArray <MKAIScanTimePointModel *>*)pointList
          sucBlock:(void (^)(void))sucBlock
       failedBlock:(void (^)(NSError *error))failedBlock;

/// 扫描时间点分钟档位仅支持00/10/20/30/40/50
- (NSArray <NSString *> *)timePointMinuteGearList;
@end

NS_ASSUME_NONNULL_END

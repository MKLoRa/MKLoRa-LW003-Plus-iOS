//
//  MKAITimingImmediatelyModel.h
//  MKLoRaWAN-AI_Example
//
//  Created by aa on 2022/10/22.
//  Copyright © 2022 aadyx2007@163.com. All rights reserved.
//

#import <Foundation/Foundation.h>

#import "MKAIScanTimePointModel.h"
#import "MKLoRaTimingImmediatelyPageProtocol.h"

NS_ASSUME_NONNULL_BEGIN

@interface MKAITimingImmediatelyModel : NSObject <MKLoRaTimingImmediatelyPageProtocol>

@property (nonatomic, copy)NSString *duration;

@property (nonatomic, strong)NSArray <MKAIScanTimePointModel *>*pointList;

- (void)readDataWithSucBlock:(void (^)(void))sucBlock failedBlock:(void (^)(NSError *error))failedBlock;

- (void)configData:(NSArray <MKAIScanTimePointModel *>*)pointList
          sucBlock:(void (^)(void))sucBlock
       failedBlock:(void (^)(NSError *error))failedBlock;

@end

NS_ASSUME_NONNULL_END

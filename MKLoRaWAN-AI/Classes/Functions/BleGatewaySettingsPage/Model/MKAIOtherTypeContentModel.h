//
//  MKAIOtherTypeContentModel.h
//  MKLoRaWAN-AI_Example
//
//  Created by aa on 2022/10/31.
//  Copyright © 2022 aadyx2007@163.com. All rights reserved.
//

#import <Foundation/Foundation.h>

#import "MKAISDKNormalDefines.h"
#import "MKLoRaOtherTypeContentPageProtocol.h"

NS_ASSUME_NONNULL_BEGIN

@interface MKAIOtherBlockOptionModel : NSObject<mk_ai_otherTypeBlockDataProtocol>

/// The currently filtered data type, refer to the definition of different Bluetooth data types by the International Bluetooth Organization, 1 byte of hexadecimal data
@property (nonatomic, copy)NSString *dataType;

/// Data location to start filtering.1~29.
@property (nonatomic, assign)NSInteger minIndex;

/// Data location to end filtering.minIndex~29. 
@property (nonatomic, assign)NSInteger maxIndex;

- (BOOL)validParams;

@end

@interface MKAIOtherTypeContentModel : NSObject<mk_ai_baseContentProtocol, MKLoRaOtherTypeContentPageProtocol>

@property (nonatomic, assign)BOOL macAddress;

@property (nonatomic, assign)BOOL rssi;

@property (nonatomic, assign)BOOL timestamp;

@property (nonatomic, assign)BOOL advertising;

@property (nonatomic, assign)BOOL response;

@property (nonatomic, strong)NSMutableArray <MKAIOtherBlockOptionModel *>*blockList;

- (void)readDataWithSucBlock:(void (^)(void))sucBlock failedBlock:(void (^)(NSError *error))failedBlock;

- (void)configBlockOptionList:(NSArray <MKAIOtherBlockOptionModel *>*)list
                     sucBlock:(void (^)(void))sucBlock
                  failedBlock:(void (^)(NSError *error))failedBlock;

@end

NS_ASSUME_NONNULL_END

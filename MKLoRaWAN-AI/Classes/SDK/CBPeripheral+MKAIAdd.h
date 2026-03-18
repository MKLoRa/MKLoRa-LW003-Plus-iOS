//
//  CBPeripheral+MKAIAdd.h
//  MKLoRaWAN-AI_Example
//
//  Created by aa on 2022/10/19.
//  Copyright © 2022 aadyx2007@163.com. All rights reserved.
//

#import <CoreBluetooth/CoreBluetooth.h>

NS_ASSUME_NONNULL_BEGIN

@interface CBPeripheral (MKAIAdd)

/// R
@property (nonatomic, strong, readonly)CBCharacteristic *ai_manufacturer;

/// R
@property (nonatomic, strong, readonly)CBCharacteristic *ai_deviceModel;

/// R
@property (nonatomic, strong, readonly)CBCharacteristic *ai_seriesNumber;

/// R
@property (nonatomic, strong, readonly)CBCharacteristic *ai_hardware;

/// R
@property (nonatomic, strong, readonly)CBCharacteristic *ai_software;

/// R
@property (nonatomic, strong, readonly)CBCharacteristic *ai_firmware;

#pragma mark - custom

/// W/N
@property (nonatomic, strong, readonly)CBCharacteristic *ai_password;

/// N
@property (nonatomic, strong, readonly)CBCharacteristic *ai_disconnectType;

/// W/N
@property (nonatomic, strong, readonly)CBCharacteristic *ai_custom;

/// N
@property (nonatomic, strong, readonly)CBCharacteristic *ai_storageData;

/// N
@property (nonatomic, strong, readonly)CBCharacteristic *ai_log;

- (void)ai_updateCharacterWithService:(CBService *)service;

- (void)ai_updateCurrentNotifySuccess:(CBCharacteristic *)characteristic;

- (BOOL)ai_connectSuccess;

- (void)ai_setNil;

@end

NS_ASSUME_NONNULL_END

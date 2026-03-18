//
//  CBPeripheral+MKAIAdd.m
//  MKLoRaWAN-AI_Example
//
//  Created by aa on 2022/10/19.
//  Copyright © 2022 aadyx2007@163.com. All rights reserved.
//

#import "CBPeripheral+MKAIAdd.h"

#import <objc/runtime.h>

static const char *ai_manufacturerKey = "ai_manufacturerKey";
static const char *ai_seriesNumberKey = "ai_seriesNumberKey";
static const char *ai_deviceModelKey = "ai_deviceModelKey";
static const char *ai_hardwareKey = "ai_hardwareKey";
static const char *ai_softwareKey = "ai_softwareKey";
static const char *ai_firmwareKey = "ai_firmwareKey";

static const char *ai_passwordKey = "ai_passwordKey";
static const char *ai_disconnectTypeKey = "ai_disconnectTypeKey";
static const char *ai_customKey = "ai_customKey";
static const char *ai_storageDataKey = "ai_storageDataKey";
static const char *ai_logKey = "ai_logKey";

static const char *ai_passwordNotifySuccessKey = "ai_passwordNotifySuccessKey";
static const char *ai_disconnectTypeNotifySuccessKey = "ai_disconnectTypeNotifySuccessKey";
static const char *ai_customNotifySuccessKey = "ai_customNotifySuccessKey";

@implementation CBPeripheral (MKAIAdd)

- (void)ai_updateCharacterWithService:(CBService *)service {
    NSArray *characteristicList = service.characteristics;
    if ([service.UUID isEqual:[CBUUID UUIDWithString:@"180A"]]) {
        //设备信息
        for (CBCharacteristic *characteristic in characteristicList) {
            if ([characteristic.UUID isEqual:[CBUUID UUIDWithString:@"2A24"]]) {
                objc_setAssociatedObject(self, &ai_deviceModelKey, characteristic, OBJC_ASSOCIATION_RETAIN_NONATOMIC);
            }else if ([characteristic.UUID isEqual:[CBUUID UUIDWithString:@"2A25"]]) {
                objc_setAssociatedObject(self, &ai_seriesNumberKey, characteristic, OBJC_ASSOCIATION_RETAIN_NONATOMIC);
            }else if ([characteristic.UUID isEqual:[CBUUID UUIDWithString:@"2A26"]]) {
                objc_setAssociatedObject(self, &ai_firmwareKey, characteristic, OBJC_ASSOCIATION_RETAIN_NONATOMIC);
            }else if ([characteristic.UUID isEqual:[CBUUID UUIDWithString:@"2A27"]]) {
                objc_setAssociatedObject(self, &ai_hardwareKey, characteristic, OBJC_ASSOCIATION_RETAIN_NONATOMIC);
            }else if ([characteristic.UUID isEqual:[CBUUID UUIDWithString:@"2A28"]]) {
                objc_setAssociatedObject(self, &ai_softwareKey, characteristic, OBJC_ASSOCIATION_RETAIN_NONATOMIC);
            }else if ([characteristic.UUID isEqual:[CBUUID UUIDWithString:@"2A29"]]) {
                objc_setAssociatedObject(self, &ai_manufacturerKey, characteristic, OBJC_ASSOCIATION_RETAIN_NONATOMIC);
            }
        }
        return;
    }
    if ([service.UUID isEqual:[CBUUID UUIDWithString:@"AA00"]]) {
        //自定义
        for (CBCharacteristic *characteristic in characteristicList) {
            if ([characteristic.UUID isEqual:[CBUUID UUIDWithString:@"AA00"]]) {
                objc_setAssociatedObject(self, &ai_passwordKey, characteristic, OBJC_ASSOCIATION_RETAIN_NONATOMIC);
                [self setNotifyValue:YES forCharacteristic:characteristic];
            }else if ([characteristic.UUID isEqual:[CBUUID UUIDWithString:@"AA01"]]) {
                objc_setAssociatedObject(self, &ai_disconnectTypeKey, characteristic, OBJC_ASSOCIATION_RETAIN_NONATOMIC);
                [self setNotifyValue:YES forCharacteristic:characteristic];
            }else if ([characteristic.UUID isEqual:[CBUUID UUIDWithString:@"AA02"]]) {
                objc_setAssociatedObject(self, &ai_customKey, characteristic, OBJC_ASSOCIATION_RETAIN_NONATOMIC);
                [self setNotifyValue:YES forCharacteristic:characteristic];
            }else if ([characteristic.UUID isEqual:[CBUUID UUIDWithString:@"AA04"]]) {
                objc_setAssociatedObject(self, &ai_logKey, characteristic, OBJC_ASSOCIATION_RETAIN_NONATOMIC);
            }else if ([characteristic.UUID isEqual:[CBUUID UUIDWithString:@"AA05"]]) {
                objc_setAssociatedObject(self, &ai_storageDataKey, characteristic, OBJC_ASSOCIATION_RETAIN_NONATOMIC);
            }
        }
        return;
    }
}

- (void)ai_updateCurrentNotifySuccess:(CBCharacteristic *)characteristic {
    if ([characteristic.UUID isEqual:[CBUUID UUIDWithString:@"AA00"]]) {
        objc_setAssociatedObject(self, &ai_passwordNotifySuccessKey, @(YES), OBJC_ASSOCIATION_RETAIN_NONATOMIC);
        return;
    }
    if ([characteristic.UUID isEqual:[CBUUID UUIDWithString:@"AA01"]]) {
        objc_setAssociatedObject(self, &ai_disconnectTypeNotifySuccessKey, @(YES), OBJC_ASSOCIATION_RETAIN_NONATOMIC);
        return;
    }
    if ([characteristic.UUID isEqual:[CBUUID UUIDWithString:@"AA02"]]) {
        objc_setAssociatedObject(self, &ai_customNotifySuccessKey, @(YES), OBJC_ASSOCIATION_RETAIN_NONATOMIC);
        return;
    }
}

- (BOOL)ai_connectSuccess {
    if (![objc_getAssociatedObject(self, &ai_customNotifySuccessKey) boolValue] || ![objc_getAssociatedObject(self, &ai_passwordNotifySuccessKey) boolValue] || ![objc_getAssociatedObject(self, &ai_disconnectTypeNotifySuccessKey) boolValue]) {
        return NO;
    }
    if (!self.ai_manufacturer || !self.ai_deviceModel || !self.ai_hardware || !self.ai_software || !self.ai_firmware) {
        return NO;
    }
    if (!self.ai_password || !self.ai_disconnectType || !self.ai_custom || !self.ai_log || !self.ai_storageData) {
        return NO;
    }
    return YES;
}

- (void)ai_setNil {
    objc_setAssociatedObject(self, &ai_manufacturerKey, nil, OBJC_ASSOCIATION_RETAIN_NONATOMIC);
    objc_setAssociatedObject(self, &ai_seriesNumberKey, nil, OBJC_ASSOCIATION_RETAIN_NONATOMIC);
    objc_setAssociatedObject(self, &ai_deviceModelKey, nil, OBJC_ASSOCIATION_RETAIN_NONATOMIC);
    objc_setAssociatedObject(self, &ai_hardwareKey, nil, OBJC_ASSOCIATION_RETAIN_NONATOMIC);
    objc_setAssociatedObject(self, &ai_softwareKey, nil, OBJC_ASSOCIATION_RETAIN_NONATOMIC);
    objc_setAssociatedObject(self, &ai_firmwareKey, nil, OBJC_ASSOCIATION_RETAIN_NONATOMIC);
    
    objc_setAssociatedObject(self, &ai_passwordKey, nil, OBJC_ASSOCIATION_RETAIN_NONATOMIC);
    objc_setAssociatedObject(self, &ai_disconnectTypeKey, nil, OBJC_ASSOCIATION_RETAIN_NONATOMIC);
    objc_setAssociatedObject(self, &ai_customKey, nil, OBJC_ASSOCIATION_RETAIN_NONATOMIC);
    objc_setAssociatedObject(self, &ai_storageDataKey, nil, OBJC_ASSOCIATION_RETAIN_NONATOMIC);
    objc_setAssociatedObject(self, &ai_logKey, nil, OBJC_ASSOCIATION_RETAIN_NONATOMIC);
    
    objc_setAssociatedObject(self, &ai_passwordNotifySuccessKey, nil, OBJC_ASSOCIATION_RETAIN_NONATOMIC);
    objc_setAssociatedObject(self, &ai_disconnectTypeNotifySuccessKey, nil, OBJC_ASSOCIATION_RETAIN_NONATOMIC);
    objc_setAssociatedObject(self, &ai_customNotifySuccessKey, nil, OBJC_ASSOCIATION_RETAIN_NONATOMIC);
}

#pragma mark - getter

- (CBCharacteristic *)ai_manufacturer {
    return objc_getAssociatedObject(self, &ai_manufacturerKey);
}

- (CBCharacteristic *)ai_seriesNumber {
    return objc_getAssociatedObject(self, &ai_seriesNumberKey);
}

- (CBCharacteristic *)ai_deviceModel {
    return objc_getAssociatedObject(self, &ai_deviceModelKey);
}

- (CBCharacteristic *)ai_hardware {
    return objc_getAssociatedObject(self, &ai_hardwareKey);
}

- (CBCharacteristic *)ai_software {
    return objc_getAssociatedObject(self, &ai_softwareKey);
}

- (CBCharacteristic *)ai_firmware {
    return objc_getAssociatedObject(self, &ai_firmwareKey);
}

- (CBCharacteristic *)ai_password {
    return objc_getAssociatedObject(self, &ai_passwordKey);
}

- (CBCharacteristic *)ai_disconnectType {
    return objc_getAssociatedObject(self, &ai_disconnectTypeKey);
}

- (CBCharacteristic *)ai_custom {
    return objc_getAssociatedObject(self, &ai_customKey);
}

- (CBCharacteristic *)ai_storageData {
    return objc_getAssociatedObject(self, &ai_storageDataKey);
}

- (CBCharacteristic *)ai_log {
    return objc_getAssociatedObject(self, &ai_logKey);
}

@end

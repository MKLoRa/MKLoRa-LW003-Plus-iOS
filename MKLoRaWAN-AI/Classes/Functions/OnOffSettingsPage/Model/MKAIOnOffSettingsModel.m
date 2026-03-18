//
//  MKAIOnOffSettingsModel.m
//  MKLoRaWAN-AI_Example
//
//  Created by aa on 2022/11/4.
//  Copyright © 2022 aadyx2007@163.com. All rights reserved.
//

#import "MKAIOnOffSettingsModel.h"

#import "MKMacroDefines.h"

#import "MKAIInterface.h"
#import "MKAIInterface+MKAIConfig.h"

@interface MKAIOnOffSettingsModel ()

@property (nonatomic, strong)dispatch_queue_t readQueue;

@property (nonatomic, strong)dispatch_semaphore_t semaphore;

@end

@implementation MKAIOnOffSettingsModel

- (void)readDataWithSucBlock:(void (^)(void))sucBlock failedBlock:(void (^)(NSError *error))failedBlock {
    dispatch_async(self.readQueue, ^{
        if (![self readOnOffMethod]) {
            [self operationFailedBlockWithMsg:@"Read On Off Method Error" block:failedBlock];
            return;
        }
        if (![self readOFFByButton]) {
            [self operationFailedBlockWithMsg:@"Read OFF By Button Error" block:failedBlock];
            return;
        }
        if (![self readShutDownPayload]) {
            [self operationFailedBlockWithMsg:@"Read Shut-Down Payload Error" block:failedBlock];
            return;
        }
        if (![self readAutoPowerOn]) {
            [self operationFailedBlockWithMsg:@"Read Auto Power-on Error" block:failedBlock];
            return;
        }
        moko_dispatch_main_safe(^{
            if (sucBlock) {
                sucBlock();
            }
        });
    });
}

- (void)configDataWithSucBlock:(void (^)(void))sucBlock failedBlock:(void (^)(NSError *error))failedBlock {
    dispatch_async(self.readQueue, ^{
        if (![self configOnOffMethod]) {
            [self operationFailedBlockWithMsg:@"Config On Off Method Error" block:failedBlock];
            return;
        }
        if (![self configOffByButton]) {
            [self operationFailedBlockWithMsg:@"Config OFF By Button Error" block:failedBlock];
            return;
        }
        if (![self configShutDownPayload]) {
            [self operationFailedBlockWithMsg:@"Config Shut-Down Payload Error" block:failedBlock];
            return;
        }
        if (![self configAutoPowerOn]) {
            [self operationFailedBlockWithMsg:@"Config Auto Power-on Error" block:failedBlock];
            return;
        }
        moko_dispatch_main_safe(^{
            if (sucBlock) {
                sucBlock();
            }
        });
    });
}


#pragma mark - interfae
- (BOOL)readOnOffMethod {
    __block BOOL success = NO;
    [MKAIInterface ai_readMagnetTurnOnMethodWithSucBlock:^(id  _Nonnull returnData) {
        success = YES;
        self.onOffMethod = [returnData[@"result"][@"method"] integerValue];
        dispatch_semaphore_signal(self.semaphore);
    } failedBlock:^(NSError * _Nonnull error) {
        dispatch_semaphore_signal(self.semaphore);
    }];
    dispatch_semaphore_wait(self.semaphore, DISPATCH_TIME_FOREVER);
    return success;
}

- (BOOL)configOnOffMethod {
    __block BOOL success = NO;
    [MKAIInterface ai_configMagnetTurnOnMethod:self.onOffMethod sucBlock:^{
        success = YES;
        dispatch_semaphore_signal(self.semaphore);
    } failedBlock:^(NSError * _Nonnull error) {
        dispatch_semaphore_signal(self.semaphore);
    }];
    
    dispatch_semaphore_wait(self.semaphore, DISPATCH_TIME_FOREVER);
    return success;
}

- (BOOL)readOFFByButton {
    __block BOOL success = NO;
    [MKAIInterface ai_readTurnOffDeviceByButtonStatusWithSucBlock:^(id  _Nonnull returnData) {
        success = YES;
        self.offByButton = [returnData[@"result"][@"isOn"] boolValue];
        dispatch_semaphore_signal(self.semaphore);
    } failedBlock:^(NSError * _Nonnull error) {
        dispatch_semaphore_signal(self.semaphore);
    }];
    dispatch_semaphore_wait(self.semaphore, DISPATCH_TIME_FOREVER);
    return success;
}

- (BOOL)configOffByButton {
    __block BOOL success = NO;
    [MKAIInterface ai_configTurnOffDeviceByButtonStatus:self.offByButton sucBlock:^{
        success = YES;
        dispatch_semaphore_signal(self.semaphore);
    } failedBlock:^(NSError * _Nonnull error) {
        dispatch_semaphore_signal(self.semaphore);
    }];
    dispatch_semaphore_wait(self.semaphore, DISPATCH_TIME_FOREVER);
    return success;
}

- (BOOL)readShutDownPayload {
    __block BOOL success = NO;
    [MKAIInterface ai_readShutDownPayloadStatusWithSucBlock:^(id  _Nonnull returnData) {
        success = YES;
        self.shutDownPayload = [returnData[@"result"][@"isOn"] boolValue];
        dispatch_semaphore_signal(self.semaphore);
    } failedBlock:^(NSError * _Nonnull error) {
        dispatch_semaphore_signal(self.semaphore);
    }];
    dispatch_semaphore_wait(self.semaphore, DISPATCH_TIME_FOREVER);
    return success;
}

- (BOOL)configShutDownPayload {
    __block BOOL success = NO;
    [MKAIInterface ai_configShutDownPayloadStatus:self.shutDownPayload sucBlock:^{
        success = YES;
        dispatch_semaphore_signal(self.semaphore);
    } failedBlock:^(NSError * _Nonnull error) {
        dispatch_semaphore_signal(self.semaphore);
    }];
    dispatch_semaphore_wait(self.semaphore, DISPATCH_TIME_FOREVER);
    return success;
}

- (BOOL)readAutoPowerOn {
    __block BOOL success = NO;
    [MKAIInterface ai_readAutoPowerOnAfterChargingWithSucBlock:^(id  _Nonnull returnData) {
        success = YES;
        self.autoPowerOn = [returnData[@"result"][@"isOn"] boolValue];
        dispatch_semaphore_signal(self.semaphore);
    } failedBlock:^(NSError * _Nonnull error) {
        dispatch_semaphore_signal(self.semaphore);
    }];
    dispatch_semaphore_wait(self.semaphore, DISPATCH_TIME_FOREVER);
    return success;
}

- (BOOL)configAutoPowerOn {
    __block BOOL success = NO;
    [MKAIInterface ai_configAutoPowerOnAfterCharging:self.autoPowerOn sucBlock:^{
        success = YES;
        dispatch_semaphore_signal(self.semaphore);
    } failedBlock:^(NSError * _Nonnull error) {
        dispatch_semaphore_signal(self.semaphore);
    }];
    dispatch_semaphore_wait(self.semaphore, DISPATCH_TIME_FOREVER);
    return success;
}

#pragma mark - private method
- (void)operationFailedBlockWithMsg:(NSString *)msg block:(void (^)(NSError *error))block {
    moko_dispatch_main_safe(^{
        NSError *error = [[NSError alloc] initWithDomain:@"BleSettingsParams"
                                                    code:-999
                                                userInfo:@{@"errorInfo":msg}];
        block(error);
    })
}

#pragma mark - getter
- (dispatch_semaphore_t)semaphore {
    if (!_semaphore) {
        _semaphore = dispatch_semaphore_create(0);
    }
    return _semaphore;
}

- (dispatch_queue_t)readQueue {
    if (!_readQueue) {
        _readQueue = dispatch_queue_create("BleSettingsQueue", DISPATCH_QUEUE_SERIAL);
    }
    return _readQueue;
}

@end

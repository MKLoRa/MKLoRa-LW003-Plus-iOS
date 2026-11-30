//
//  MKAILoRaAppSettingModel.m
//  MKLoRaWAN-AI_Example
//
//  Created by aa on 2022/3/16.
//  Copyright © 2022 aadyx2007@163.com. All rights reserved.
//

#import "MKAILoRaAppSettingModel.h"

#import "MKMacroDefines.h"

#import "MKAIInterface.h"
#import "MKAIInterface+MKAIConfig.h"

#import "MKLoRaMulticaseGroupController.h"
#import "MKAIMulticaseGroupModel.h"
#import "MKAIMessageTypeController.h"

@interface MKAILoRaAppSettingModel ()

@property (nonatomic, strong)dispatch_queue_t readQueue;

@property (nonatomic, strong)dispatch_semaphore_t semaphore;

@end

@implementation MKAILoRaAppSettingModel

- (void)readDataWithSucBlock:(void (^)(void))sucBlock failedBlock:(void (^)(NSError *error))failedBlock {
    dispatch_async(self.readQueue, ^{
        if (![self readTimeSyncInterval]) {
            [self operationFailedBlockWithMsg:@"Read Time Sync Interval Error" block:failedBlock];
            return;
        }
        if (![self readNetworkCheckInterval]) {
            [self operationFailedBlockWithMsg:@"Read Network Check Interval Error" block:failedBlock];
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
        if (![self validParams]) {
            [self operationFailedBlockWithMsg:@"Opps！Save failed. Please check the input characters and try again." block:failedBlock];
            return;
        }
        if (![self configTimeSyncInterval]) {
            [self operationFailedBlockWithMsg:@"Config Time Sync Interval Error" block:failedBlock];
            return;
        }
        if (![self configNetworkCheckInterval]) {
            [self operationFailedBlockWithMsg:@"Config Network Check Interval Error" block:failedBlock];
            return;
        }
        moko_dispatch_main_safe(^{
            if (sucBlock) {
                sucBlock();
            }
        });
    });
}

#pragma mark - interface
- (BOOL)readTimeSyncInterval {
    __block BOOL success = NO;
    [MKAIInterface ai_readLorawanTimeSyncIntervalWithSucBlock:^(id  _Nonnull returnData) {
        success = YES;
        self.timeSyncInterval = returnData[@"result"][@"interval"];
        dispatch_semaphore_signal(self.semaphore);
    } failedBlock:^(NSError * _Nonnull error) {
        dispatch_semaphore_signal(self.semaphore);
    }];
    dispatch_semaphore_wait(self.semaphore, DISPATCH_TIME_FOREVER);
    return success;
}

- (BOOL)configTimeSyncInterval {
    __block BOOL success = NO;
    [MKAIInterface ai_configTimeSyncInterval:[self.timeSyncInterval integerValue] sucBlock:^{
        success = YES;
        dispatch_semaphore_signal(self.semaphore);
    } failedBlock:^(NSError * _Nonnull error) {
        dispatch_semaphore_signal(self.semaphore);
    }];
    dispatch_semaphore_wait(self.semaphore, DISPATCH_TIME_FOREVER);
    return success;
}

- (BOOL)readNetworkCheckInterval {
    __block BOOL success = NO;
    [MKAIInterface ai_readLorawanNetworkCheckIntervalWithSucBlock:^(id  _Nonnull returnData) {
        success = YES;
        self.checkInterval = returnData[@"result"][@"interval"];
        dispatch_semaphore_signal(self.semaphore);
    } failedBlock:^(NSError * _Nonnull error) {
        dispatch_semaphore_signal(self.semaphore);
    }];
    dispatch_semaphore_wait(self.semaphore, DISPATCH_TIME_FOREVER);
    return success;
}

- (BOOL)configNetworkCheckInterval {
    __block BOOL success = NO;
    [MKAIInterface ai_configLorawanNetworkCheckInterval:[self.checkInterval integerValue] sucBlock:^{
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
        NSError *error = [[NSError alloc] initWithDomain:@"LoRaAppSettingParams"
                                                    code:-999
                                                userInfo:@{@"errorInfo":msg}];
        block(error);
    })
}

- (BOOL)validParams {
    if (!ValidStr(self.timeSyncInterval) || [self.timeSyncInterval integerValue] < 0 || [self.timeSyncInterval integerValue] > 255) {
        return NO;
    }
    if (!ValidStr(self.checkInterval) || [self.checkInterval integerValue] < 0 || [self.checkInterval integerValue] > 255) {
        return NO;
    }
    return YES;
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
        _readQueue = dispatch_queue_create("LoRaAppSettingQueue", DISPATCH_QUEUE_SERIAL);
    }
    return _readQueue;
}

#pragma mark - MKLoRaApplicationPageProtocol optional
- (NSString *)checkIntervalTitle {
    return @"Network Check Interval";
}

- (NSString *)checkIntervalPlaceholder {
    return @"0~255";
}

- (NSString *)checkIntervalUnit {
    return @"H";
}

- (BOOL)showMulticaseGroup {
    return YES;
}

- (NSString *)multicaseGroupTitle {
    return @"Multicase Group";
}

- (void)pushToMessageTypePageFromController:(UIViewController *)controller {
    MKAIMessageTypeController *vc = [[MKAIMessageTypeController alloc] init];
    [controller.navigationController pushViewController:vc animated:YES];
}

- (void)pushToMulticaseGroupPageFromController:(UIViewController *)controller {
    MKLoRaMulticaseGroupController *vc = [[MKLoRaMulticaseGroupController alloc] init];
    vc.protocol = [[MKAIMulticaseGroupModel alloc] init];
    [controller.navigationController pushViewController:vc animated:YES];
}

@end

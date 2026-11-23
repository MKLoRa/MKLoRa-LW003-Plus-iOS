//
//  MKAIDebuggerModel.m
//  MKLoRaWAN-AI
//
//  Created by aa on 2026/11/23.
//  Copyright © 2026 aadyx2007@163.com. All rights reserved.
//

#import "MKAIDebuggerModel.h"

#import "MKAICentralManager.h"
#import "MKLoRaLogDatabaseManager.h"

@interface MKAIDebuggerModel ()<mk_ai_centralManagerLogDelegate>

@property (nonatomic, copy)void (^logBlock)(NSString *log);

@end

@implementation MKAIDebuggerModel

#pragma mark - MKLoRaDebuggerPageProtocol
- (void)fetchLogDataWithSucBlock:(void (^)(NSArray<NSDictionary *> * _Nonnull))sucBlock
                     failedBlock:(void (^)(NSError * _Nonnull))failedBlock {
    [MKLoRaLogDatabaseManager readLocalLogsWithMacAddress:self.macAddress
                                             databaseName:@"MKAILogDB"
                                                tableName:@"MKAILogDataTable"
                                                 sucBlock:sucBlock
                                              failedBlock:failedBlock];
}

- (void)deleteAllLogsWithSucBlock:(void (^)(void))sucBlock
                      failedBlock:(void (^)(NSError * _Nonnull))failedBlock {
    [MKLoRaLogDatabaseManager deleteDatasWithMacAddress:self.macAddress
                                           databaseName:@"MKAILogDB"
                                              tableName:@"MKAILogDataTable"
                                               sucBlock:sucBlock
                                            failedBlock:failedBlock];
}

- (void)insertLogDatas:(NSArray<NSDictionary *> *)logList
            macAddress:(NSString *)macAddress
             sucBlock:(void (^)(void))sucBlock
          failedBlock:(void (^)(NSError * _Nonnull))failedBlock {
    [MKLoRaLogDatabaseManager insertLogDatas:logList
                                  macAddress:macAddress
                                databaseName:@"MKAILogDB"
                                   tableName:@"MKAILogDataTable"
                                    sucBlock:sucBlock
                                 failedBlock:failedBlock];
}

- (void)startDebuggerModeWithLogBlock:(void (^)(NSString * _Nonnull))logBlock {
    self.logBlock = logBlock;
    [MKAICentralManager shared].logDelegate = self;
    [[MKAICentralManager shared] notifyLogData:YES];
}

- (void)stopDebuggerMode {
    self.logBlock = nil;
    [[MKAICentralManager shared] notifyLogData:NO];
}

#pragma mark - mk_ai_centralManagerLogDelegate
- (void)mk_ai_receiveLog:(NSString *)deviceLog {
    if (!self.logBlock || deviceLog.length == 0) {
        return;
    }
    self.logBlock(deviceLog);
}

#pragma mark - getter
- (BOOL)isDeviceConnected {
    return ([MKAICentralManager shared].connectStatus == mk_ai_centralConnectStatusConnected);
}

#pragma mark - MKLoRaDebuggerPageProtocol optional
- (NSString *)debuggerModeStartNotificationName {
    return @"mk_ai_startDebuggerMode";
}

- (NSString *)debuggerModeStopNotificationName {
    return @"mk_ai_stopDebuggerMode";
}

- (NSString *)popToRootViewControllerNotificationName {
    return @"mk_ai_popToRootViewControllerNotification";
}

- (NSString *)peripheralConnectStateChangedNotificationName {
    return mk_ai_peripheralConnectStateChangedNotification;
}

@end

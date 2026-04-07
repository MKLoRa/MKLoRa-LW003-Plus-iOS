//
//  MKAIInterface.m
//  MKLoRaWAN-AI_Example
//
//  Created by aa on 2022/10/19.
//  Copyright © 2022 aadyx2007@163.com. All rights reserved.
//

#import "MKAIInterface.h"

#import "MKBLEBaseSDKDefines.h"
#import "MKBLEBaseSDKAdopter.h"

#import "MKAICentralManager.h"
#import "MKAIOperationID.h"
#import "MKAIOperation.h"
#import "CBPeripheral+MKAIAdd.h"
#import "MKAISDKDataAdopter.h"

#define centralManager [MKAICentralManager shared]
#define peripheral ([MKAICentralManager shared].peripheral)

@implementation MKAIInterface

#pragma mark *********************Device Service Information*****************

+ (void)ai_readDeviceModelWithSucBlock:(void (^)(id returnData))sucBlock
                           failedBlock:(void (^)(NSError *error))failedBlock {
    [centralManager addReadTaskWithTaskID:mk_ai_taskReadDeviceModelOperation
                           characteristic:peripheral.ai_deviceModel
                             successBlock:sucBlock
                             failureBlock:failedBlock];
}

+ (void)ai_readFirmwareWithSucBlock:(void (^)(id returnData))sucBlock
                        failedBlock:(void (^)(NSError *error))failedBlock {
    [centralManager addReadTaskWithTaskID:mk_ai_taskReadFirmwareOperation
                           characteristic:peripheral.ai_firmware
                             successBlock:sucBlock
                             failureBlock:failedBlock];
}

+ (void)ai_readHardwareWithSucBlock:(void (^)(id returnData))sucBlock
                        failedBlock:(void (^)(NSError *error))failedBlock {
    [centralManager addReadTaskWithTaskID:mk_ai_taskReadHardwareOperation
                           characteristic:peripheral.ai_hardware
                             successBlock:sucBlock
                             failureBlock:failedBlock];
}

+ (void)ai_readSoftwareWithSucBlock:(void (^)(id returnData))sucBlock
                        failedBlock:(void (^)(NSError *error))failedBlock {
    [centralManager addReadTaskWithTaskID:mk_ai_taskReadSoftwareOperation
                           characteristic:peripheral.ai_software
                             successBlock:sucBlock
                             failureBlock:failedBlock];
}

+ (void)ai_readManufacturerWithSucBlock:(void (^)(id returnData))sucBlock
                            failedBlock:(void (^)(NSError *error))failedBlock {
    [centralManager addReadTaskWithTaskID:mk_ai_taskReadManufacturerOperation
                           characteristic:peripheral.ai_manufacturer
                             successBlock:sucBlock
                             failureBlock:failedBlock];
}

#pragma mark *************************System***********************

+ (void)ai_readMacAddressWithSucBlock:(void (^)(id returnData))sucBlock
                          failedBlock:(void (^)(NSError *error))failedBlock {
    [self readDataWithTaskID:mk_ai_taskReadMacAddressOperation
                     cmdFlag:@"0015"
                    sucBlock:sucBlock
                 failedBlock:failedBlock];
}

+ (void)ai_readLowPowerStatusWithSucBlock:(void (^)(id returnData))sucBlock
                              failedBlock:(void (^)(NSError *error))failedBlock {
    [self readDataWithTaskID:mk_ai_taskReadLowPowerStatusOperation
                     cmdFlag:@"0016"
                    sucBlock:sucBlock
                 failedBlock:failedBlock];
}

+ (void)ai_readTimeZoneWithSucBlock:(void (^)(id returnData))sucBlock
                        failedBlock:(void (^)(NSError *error))failedBlock {
    [self readDataWithTaskID:mk_ai_taskReadTimeZoneOperation
                     cmdFlag:@"0021"
                    sucBlock:sucBlock
                 failedBlock:failedBlock];
}

+ (void)ai_readHeartbeatIntervalWithSucBlock:(void (^)(id returnData))sucBlock
                                 failedBlock:(void (^)(NSError *error))failedBlock {
    [self readDataWithTaskID:mk_ai_taskReadHeartbeatIntervalOperation
                     cmdFlag:@"0022"
                    sucBlock:sucBlock
                 failedBlock:failedBlock];
}

+ (void)ai_readIndicatorSettingsWithSucBlock:(void (^)(id returnData))sucBlock
                                 failedBlock:(void (^)(NSError *error))failedBlock {
    [self readDataWithTaskID:mk_ai_taskReadIndicatorSettingsOperation
                     cmdFlag:@"0023"
                    sucBlock:sucBlock
                 failedBlock:failedBlock];
}

+ (void)ai_readMagnetTurnOnMethodWithSucBlock:(void (^)(id returnData))sucBlock
                                  failedBlock:(void (^)(NSError *error))failedBlock {
    [self readDataWithTaskID:mk_ai_taskReadMagnetTurnOnMethodOperation
                     cmdFlag:@"0024"
                    sucBlock:sucBlock
                 failedBlock:failedBlock];
}

+ (void)ai_readTurnOffDeviceByButtonStatusWithSucBlock:(void (^)(id returnData))sucBlock
                                           failedBlock:(void (^)(NSError *error))failedBlock {
    [self readDataWithTaskID:mk_ai_taskReadTurnOffDeviceByButtonStatusOperation
                     cmdFlag:@"0025"
                    sucBlock:sucBlock
                 failedBlock:failedBlock];
}

+ (void)ai_readShutDownPayloadStatusWithSucBlock:(void (^)(id returnData))sucBlock
                                     failedBlock:(void (^)(NSError * error))failedBlock {
    [self readDataWithTaskID:mk_ai_taskReadShutDownPayloadStatusOperation
                     cmdFlag:@"0026"
                    sucBlock:sucBlock
                 failedBlock:failedBlock];
}

+ (void)ai_readThreeAxisWakeupConditionsWithSucBlock:(void (^)(id returnData))sucBlock
                                         failedBlock:(void (^)(NSError *error))failedBlock {
    [self readDataWithTaskID:mk_ai_taskReadThreeAxisWakeupConditionsOperation
                     cmdFlag:@"0028"
                    sucBlock:sucBlock
                 failedBlock:failedBlock];
}

+ (void)ai_readThreeAxisMotionParametersWithSucBlock:(void (^)(id returnData))sucBlock
                                         failedBlock:(void (^)(NSError *error))failedBlock {
    [self readDataWithTaskID:mk_ai_taskReadThreeAxisMotionParametersOperation
                     cmdFlag:@"0029"
                    sucBlock:sucBlock
                 failedBlock:failedBlock];
}

+ (void)ai_readContinuityTransferFunctionStatusWithSucBlock:(void (^)(id returnData))sucBlock
                                                failedBlock:(void (^)(NSError *error))failedBlock {
    [self readDataWithTaskID:mk_ai_taskReadContinuityTransferFunctionStatusOperation
                     cmdFlag:@"002a"
                    sucBlock:sucBlock
                 failedBlock:failedBlock];
}

+ (void)ai_readBatteryVoltageWithSucBlock:(void (^)(id returnData))sucBlock
                              failedBlock:(void (^)(NSError *error))failedBlock {
    [self readDataWithTaskID:mk_ai_taskReadBatteryVoltageOperation
                     cmdFlag:@"0040"
                    sucBlock:sucBlock
                 failedBlock:failedBlock];
}

+ (void)ai_readPCBAStatusWithSucBlock:(void (^)(id returnData))sucBlock
                          failedBlock:(void (^)(NSError *error))failedBlock {
    [self readDataWithTaskID:mk_ai_taskReadPCBAStatusOperation
                     cmdFlag:@"0041"
                    sucBlock:sucBlock
                 failedBlock:failedBlock];
}

+ (void)ai_readSelftestStatusWithSucBlock:(void (^)(id returnData))sucBlock
                              failedBlock:(void (^)(NSError *error))failedBlock {
    [self readDataWithTaskID:mk_ai_taskReadSelftestStatusOperation
                     cmdFlag:@"0042"
                    sucBlock:sucBlock
                 failedBlock:failedBlock];
}

+ (void)ai_readTemperatureWithSucBlock:(void (^)(id returnData))sucBlock
                           failedBlock:(void (^)(NSError *error))failedBlock {
    [self readDataWithTaskID:mk_ai_taskReadTemperatureOperation
                     cmdFlag:@"0043"
                    sucBlock:sucBlock
                 failedBlock:failedBlock];
}

+ (void)ai_readHumidityWithSucBlock:(void (^)(id returnData))sucBlock
                        failedBlock:(void (^)(NSError *error))failedBlock {
    [self readDataWithTaskID:mk_ai_taskReadHumidityOperation
                     cmdFlag:@"0045"
                    sucBlock:sucBlock
                 failedBlock:failedBlock];
}

+ (void)ai_readSolarBoardChargingCurrentWithSucBlock:(void (^)(id returnData))sucBlock
                                         failedBlock:(void (^)(NSError *error))failedBlock {
    [self readDataWithTaskID:mk_ai_taskReadSolarBoardChargingCurrentOperation
                     cmdFlag:@"0046"
                    sucBlock:sucBlock
                 failedBlock:failedBlock];
}

#pragma mark **************************************** Battery ************************************************

+ (void)ai_readBatteryInformationWithSucBlock:(void (^)(id returnData))sucBlock
                                  failedBlock:(void (^)(NSError *error))failedBlock {
    [self readDataWithTaskID:mk_ai_taskReadBatteryInformationOperation
                     cmdFlag:@"0101"
                    sucBlock:sucBlock
                 failedBlock:failedBlock];
}

+ (void)ai_readLastCycleBatteryInformationWithSucBlock:(void (^)(id returnData))sucBlock
                                           failedBlock:(void (^)(NSError *error))failedBlock {
    [self readDataWithTaskID:mk_ai_taskReadLastCycleBatteryInformationOperation
                     cmdFlag:@"0102"
                    sucBlock:sucBlock
                 failedBlock:failedBlock];
}

+ (void)ai_readAllCycleBatteryInformationWithSucBlock:(void (^)(id returnData))sucBlock
                                          failedBlock:(void (^)(NSError *error))failedBlock {
    [self readDataWithTaskID:mk_ai_taskReadAllCycleBatteryInformationOperation
                     cmdFlag:@"0103"
                    sucBlock:sucBlock
                 failedBlock:failedBlock];
}

+ (void)ai_readLowPowerPromptWithSucBlock:(void (^)(id returnData))sucBlock
                              failedBlock:(void (^)(NSError *error))failedBlock {
    [self readDataWithTaskID:mk_ai_taskReadLowPowerPromptOperation
                     cmdFlag:@"0104"
                    sucBlock:sucBlock
                 failedBlock:failedBlock];
}

+ (void)ai_readLowPowerPayloadStatusWithSucBlock:(void (^)(id returnData))sucBlock
                                     failedBlock:(void (^)(NSError *error))failedBlock {
    [self readDataWithTaskID:mk_ai_taskReadLowPowerPayloadStatusOperation
                     cmdFlag:@"0106"
                    sucBlock:sucBlock
                 failedBlock:failedBlock];
}

+ (void)ai_readLowPowerPayloadIntervalWithSucBlock:(void (^)(id returnData))sucBlock
                                       failedBlock:(void (^)(NSError *error))failedBlock {
    [self readDataWithTaskID:mk_ai_taskReadLowPowerPayloadIntervalOperation
                     cmdFlag:@"0107"
                    sucBlock:sucBlock
                 failedBlock:failedBlock];
}

+ (void)ai_readAutoPowerOnAfterChargingWithSucBlock:(void (^)(id returnData))sucBlock
                                        failedBlock:(void (^)(NSError *error))failedBlock {
    [self readDataWithTaskID:mk_ai_taskReadAutoPowerOnAfterChargingOperation
                     cmdFlag:@"0108"
                    sucBlock:sucBlock
                 failedBlock:failedBlock];
}

+ (void)ai_readLowPowerLoRaVoltageThresholdWithSucBlock:(void (^)(id returnData))sucBlock
                                            failedBlock:(void (^)(NSError *error))failedBlock{
    [self readDataWithTaskID:mk_ai_taskReadLowPowerLoRaVoltageThresholdOperation
                     cmdFlag:@"010a"
                    sucBlock:sucBlock
                 failedBlock:failedBlock];
}

+ (void)ai_readLowPowerLoRaMinSampleIntervalWithSucBlock:(void (^)(id returnData))sucBlock
                                             failedBlock:(void (^)(NSError *error))failedBlock {
    [self readDataWithTaskID:mk_ai_taskReadLowPowerLoRaMinSampleIntervalOperation
                     cmdFlag:@"010b"
                    sucBlock:sucBlock
                 failedBlock:failedBlock];
}

+ (void)ai_readLowPowerLoRaSampleTimesWithSucBlock:(void (^)(id returnData))sucBlock
                                       failedBlock:(void (^)(NSError *error))failedBlock {
    [self readDataWithTaskID:mk_ai_taskReadLowPowerLoRaSampleTimesOperation
                     cmdFlag:@"010c"
                    sucBlock:sucBlock
                 failedBlock:failedBlock];
}

+ (void)ai_readLowPowerGPSVoltageThresholdWithSucBlock:(void (^)(id returnData))sucBlock
                                           failedBlock:(void (^)(NSError *error))failedBlock {
    [self readDataWithTaskID:mk_ai_taskReadLowPowerGPSVoltageThresholdOperation
                     cmdFlag:@"010e"
                    sucBlock:sucBlock
                 failedBlock:failedBlock];
}

+ (void)ai_readLowPowerGPSMinSampleIntervalWithSucBlock:(void (^)(id returnData))sucBlock
                                            failedBlock:(void (^)(NSError *error))failedBlock {
    [self readDataWithTaskID:mk_ai_taskReadLowPowerGPSMinSampleIntervalOperation
                     cmdFlag:@"010f"
                    sucBlock:sucBlock
                 failedBlock:failedBlock];
}

+ (void)ai_readLowPowerGPSSampleTimesWithSucBlock:(void (^)(id returnData))sucBlock
                                      failedBlock:(void (^)(NSError *error))failedBlock {
    [self readDataWithTaskID:mk_ai_taskReadLowPowerGPSSampleTimesOperation
                     cmdFlag:@"0110"
                    sucBlock:sucBlock
                 failedBlock:failedBlock];
}

#pragma mark *************************Ble Params***********************
+ (void)ai_readConnectationNeedPasswordWithSucBlock:(void (^)(id returnData))sucBlock
                                        failedBlock:(void (^)(NSError *error))failedBlock {
    [self readDataWithTaskID:mk_ai_taskReadConnectationNeedPasswordOperation
                     cmdFlag:@"0200"
                    sucBlock:sucBlock
                 failedBlock:failedBlock];
}

+ (void)ai_readPasswordWithSucBlock:(void (^)(id returnData))sucBlock
                        failedBlock:(void (^)(NSError *error))failedBlock {
    [self readDataWithTaskID:mk_ai_taskReadPasswordOperation
                     cmdFlag:@"0201"
                    sucBlock:sucBlock
                 failedBlock:failedBlock];
}

+ (void)ai_readBroadcastTimeoutWithSucBlock:(void (^)(id returnData))sucBlock
                                failedBlock:(void (^)(NSError *error))failedBlock {
    [self readDataWithTaskID:mk_ai_taskReadBroadcastTimeoutOperation
                     cmdFlag:@"0202"
                    sucBlock:sucBlock
                 failedBlock:failedBlock];
}

+ (void)ai_readBeaconStatusWithSucBlock:(void (^)(id returnData))sucBlock
                            failedBlock:(void (^)(NSError *error))failedBlock {
    [self readDataWithTaskID:mk_ai_taskReadBeaconStatusOperation
                     cmdFlag:@"0203"
                    sucBlock:sucBlock
                 failedBlock:failedBlock];
}

+ (void)ai_readAdvIntervalWithSucBlock:(void (^)(id returnData))sucBlock
                           failedBlock:(void (^)(NSError *error))failedBlock {
    [self readDataWithTaskID:mk_ai_taskReadAdvIntervalOperation
                     cmdFlag:@"0204"
                    sucBlock:sucBlock
                 failedBlock:failedBlock];
}

+ (void)ai_readTxPowerWithSucBlock:(void (^)(id returnData))sucBlock
                       failedBlock:(void (^)(NSError *error))failedBlock {
    [self readDataWithTaskID:mk_ai_taskReadTxPowerOperation
                     cmdFlag:@"0205"
                    sucBlock:sucBlock
                 failedBlock:failedBlock];
}

+ (void)ai_readDeviceNameWithSucBlock:(void (^)(id returnData))sucBlock
                          failedBlock:(void (^)(NSError *error))failedBlock {
    [self readDataWithTaskID:mk_ai_taskReadDeviceNameOperation
                     cmdFlag:@"0206"
                    sucBlock:sucBlock
                 failedBlock:failedBlock];
}

#pragma mark ****************************************模式相关参数************************************************
+ (void)ai_readGpsFixStrategyWithSucBlock:(void (^)(id returnData))sucBlock
                              failedBlock:(void (^)(NSError *error))failedBlock {
    [self readDataWithTaskID:mk_ai_taskReadGpsFixStrategyOperation
                     cmdFlag:@"0300"
                    sucBlock:sucBlock
                 failedBlock:failedBlock];
}

+ (void)ai_readPeriodicModeReportIntervalWithSucBlock:(void (^)(id returnData))sucBlock
                                          failedBlock:(void (^)(NSError *error))failedBlock {
    [self readDataWithTaskID:mk_ai_taskReadPeriodicModeReportIntervalOperation
                     cmdFlag:@"0321"
                    sucBlock:sucBlock
                 failedBlock:failedBlock];
}

+ (void)ai_readTimingModeReportingTimePointWithSucBlock:(void (^)(id returnData))sucBlock
                                            failedBlock:(void (^)(NSError * error))failedBlock {
    [self readDataWithTaskID:mk_ai_taskReadTimingModeReportingTimePointOperation
                     cmdFlag:@"0331"
                    sucBlock:sucBlock
                 failedBlock:failedBlock];
}

+ (void)ai_readMotionModeEventsNotifyEventOnStartWithSucBlock:(void (^)(id returnData))sucBlock
                                                  failedBlock:(void (^)(NSError * error))failedBlock {
    [self readDataWithTaskID:mk_ai_taskReadMotionModeEventsNotifyEventOnStartOperation
                     cmdFlag:@"0340"
                    sucBlock:sucBlock
                 failedBlock:failedBlock];
}

+ (void)ai_readMotionModeEventsFixOnStartWithSucBlock:(void (^)(id returnData))sucBlock
                                          failedBlock:(void (^)(NSError * error))failedBlock {
    [self readDataWithTaskID:mk_ai_taskReadMotionModeEventsFixOnStartOperation
                     cmdFlag:@"0341"
                    sucBlock:sucBlock
                 failedBlock:failedBlock];
}

+ (void)ai_readMotionModeNumberOfFixOnStartWithSucBlock:(void (^)(id returnData))sucBlock
                                            failedBlock:(void (^)(NSError * error))failedBlock {
    [self readDataWithTaskID:mk_ai_taskReadMotionModeNumberOfFixOnStartOperation
                     cmdFlag:@"0343"
                    sucBlock:sucBlock
                 failedBlock:failedBlock];
}

+ (void)ai_readMotionModeEventsNotifyEventInTripWithSucBlock:(void (^)(id returnData))sucBlock
                                                 failedBlock:(void (^)(NSError * error))failedBlock {
    [self readDataWithTaskID:mk_ai_taskReadMotionModeEventsNotifyEventInTripOperation
                     cmdFlag:@"0350"
                    sucBlock:sucBlock
                 failedBlock:failedBlock];
}

+ (void)ai_readMotionModeEventsFixInTripWithSucBlock:(void (^)(id returnData))sucBlock
                                         failedBlock:(void (^)(NSError * error))failedBlock {
    [self readDataWithTaskID:mk_ai_taskReadMotionModeEventsFixInTripOperation
                     cmdFlag:@"0351"
                    sucBlock:sucBlock
                 failedBlock:failedBlock];
}

+ (void)ai_readMotionModeReportIntervalInTripWithSucBlock:(void (^)(id returnData))sucBlock
                                              failedBlock:(void (^)(NSError * error))failedBlock {
    [self readDataWithTaskID:mk_ai_taskReadMotionModeReportIntervalInTripOperation
                     cmdFlag:@"0353"
                    sucBlock:sucBlock
                 failedBlock:failedBlock];
}

+ (void)ai_readMotionModeEventsNotifyEventOnEndWithSucBlock:(void (^)(id returnData))sucBlock
                                                failedBlock:(void (^)(NSError * error))failedBlock {
    [self readDataWithTaskID:mk_ai_taskReadMotionModeEventsNotifyEventOnEndOperation
                     cmdFlag:@"0360"
                    sucBlock:sucBlock
                 failedBlock:failedBlock];
}

+ (void)ai_readMotionModeEventsFixOnEndWithSucBlock:(void (^)(id returnData))sucBlock
                                        failedBlock:(void (^)(NSError * error))failedBlock {
    [self readDataWithTaskID:mk_ai_taskReadMotionModeEventsFixOnEndOperation
                     cmdFlag:@"0361"
                    sucBlock:sucBlock
                 failedBlock:failedBlock];
}

+ (void)ai_readMotionModeReportIntervalOnEndWithSucBlock:(void (^)(id returnData))sucBlock
                                             failedBlock:(void (^)(NSError * error))failedBlock {
    [self readDataWithTaskID:mk_ai_taskReadMotionModeReportIntervalOnEndOperation
                     cmdFlag:@"0363"
                    sucBlock:sucBlock
                 failedBlock:failedBlock];
}

+ (void)ai_readMotionModeNumberOfFixOnEndWithSucBlock:(void (^)(id returnData))sucBlock
                                          failedBlock:(void (^)(NSError * error))failedBlock {
    [self readDataWithTaskID:mk_ai_taskReadMotionModeNumberOfFixOnEndOperation
                     cmdFlag:@"0364"
                    sucBlock:sucBlock
                 failedBlock:failedBlock];
}

+ (void)ai_readMotionModeTripEndTimeoutWithSucBlock:(void (^)(id returnData))sucBlock
                                        failedBlock:(void (^)(NSError * error))failedBlock {
    [self readDataWithTaskID:mk_ai_taskReadMotionModeTripEndTimeoutOperation
                     cmdFlag:@"0365"
                    sucBlock:sucBlock
                 failedBlock:failedBlock];
}

+ (void)ai_readMotionModeEventsFixOnStationaryStateWithSucBlock:(void (^)(id returnData))sucBlock
                                                    failedBlock:(void (^)(NSError * error))failedBlock {
    [self readDataWithTaskID:mk_ai_taskReadMotionModeEventsFixOnStationaryStateOperation
                     cmdFlag:@"0370"
                    sucBlock:sucBlock
                 failedBlock:failedBlock];
}

+ (void)ai_readReportIntervalOnStationaryWithSucBlock:(void (^)(id returnData))sucBlock
                                          failedBlock:(void (^)(NSError * error))failedBlock {
    [self readDataWithTaskID:mk_ai_taskReadReportIntervalOnStationaryOperation
                     cmdFlag:@"0372"
                    sucBlock:sucBlock
                 failedBlock:failedBlock];
}

#pragma mark *************************Scan Fliter***********************

+ (void)ai_readScanningPHYTypeWithSucBlock:(void (^)(id returnData))sucBlock
                               failedBlock:(void (^)(NSError *error))failedBlock {
    [self readDataWithTaskID:mk_ai_taskReadScanningPHYTypeOperation
                     cmdFlag:@"0400"
                    sucBlock:sucBlock
                 failedBlock:failedBlock];
}

+ (void)ai_readRssiFilterValueWithSucBlock:(void (^)(id returnData))sucBlock
                               failedBlock:(void (^)(NSError *error))failedBlock {
    [self readDataWithTaskID:mk_ai_taskReadRssiFilterValueOperation
                     cmdFlag:@"0401"
                    sucBlock:sucBlock
                 failedBlock:failedBlock];
}

+ (void)ai_readFilterRelationshipWithSucBlock:(void (^)(id returnData))sucBlock
                                  failedBlock:(void (^)(NSError *error))failedBlock {
    [self readDataWithTaskID:mk_ai_taskReadFilterRelationshipOperation
                     cmdFlag:@"0402"
                    sucBlock:sucBlock
                 failedBlock:failedBlock];
}

+ (void)ai_readFilterTypeStatusWithSucBlock:(void (^)(id returnData))sucBlock
                                failedBlock:(void (^)(NSError *error))failedBlock {
    [self readDataWithTaskID:mk_ai_taskReadFilterTypeStatusOperation
                     cmdFlag:@"0403"
                    sucBlock:sucBlock
                 failedBlock:failedBlock];
}

+ (void)ai_readFilterByMacPreciseMatchWithSucBlock:(void (^)(id returnData))sucBlock
                                       failedBlock:(void (^)(NSError *error))failedBlock {
    [self readDataWithTaskID:mk_ai_taskReadFilterByMacPreciseMatchOperation
                     cmdFlag:@"0410"
                    sucBlock:sucBlock
                 failedBlock:failedBlock];
}

+ (void)ai_readFilterByMacReverseFilterWithSucBlock:(void (^)(id returnData))sucBlock
                                        failedBlock:(void (^)(NSError *error))failedBlock {
    [self readDataWithTaskID:mk_ai_taskReadFilterByMacReverseFilterOperation
                     cmdFlag:@"0411"
                    sucBlock:sucBlock
                 failedBlock:failedBlock];
}

+ (void)ai_readFilterMACAddressListWithSucBlock:(void (^)(id returnData))sucBlock
                                    failedBlock:(void (^)(NSError *error))failedBlock {
    [self readDataWithTaskID:mk_ai_taskReadFilterMACAddressListOperation
                     cmdFlag:@"0412"
                    sucBlock:sucBlock
                 failedBlock:failedBlock];
}

+ (void)ai_readFilterByAdvNamePreciseMatchWithSucBlock:(void (^)(id returnData))sucBlock
                                           failedBlock:(void (^)(NSError *error))failedBlock {
    [self readDataWithTaskID:mk_ai_taskReadFilterByAdvNamePreciseMatchOperation
                     cmdFlag:@"0418"
                    sucBlock:sucBlock
                 failedBlock:failedBlock];
}

+ (void)ai_readFilterByAdvNameReverseFilterWithSucBlock:(void (^)(id returnData))sucBlock
                                            failedBlock:(void (^)(NSError *error))failedBlock {
    [self readDataWithTaskID:mk_ai_taskReadFilterByAdvNameReverseFilterOperation
                     cmdFlag:@"0419"
                    sucBlock:sucBlock
                 failedBlock:failedBlock];
}

+ (void)ai_readFilterAdvNameListWithSucBlock:(void (^)(id returnData))sucBlock
                                 failedBlock:(void (^)(NSError *error))failedBlock {
    NSString *commandString = @"ee00041a00";
    [centralManager addTaskWithTaskID:mk_ai_taskReadFilterAdvNameListOperation
                       characteristic:peripheral.ai_custom
                          commandData:commandString
                         successBlock:^(id  _Nonnull returnData) {
        NSArray *advList = [MKAISDKDataAdopter parseFilterAdvNameList:returnData[@"result"]];
        NSDictionary *resultDic = @{@"msg":@"success",
                                    @"code":@"1",
                                    @"result":@{
                                        @"nameList":advList,
                                    },
                                    };
        MKBLEBase_main_safe(^{
            if (sucBlock) {
                sucBlock(resultDic);
            }
        });
        
    } failureBlock:failedBlock];
}



+ (void)ai_readFilterByBeaconStatusWithSucBlock:(void (^)(id returnData))sucBlock
                                    failedBlock:(void (^)(NSError *error))failedBlock {
    [self readDataWithTaskID:mk_ai_taskReadFilterByBeaconStatusOperation
                     cmdFlag:@"0420"
                    sucBlock:sucBlock
                 failedBlock:failedBlock];
}

+ (void)ai_readFilterByBeaconMajorRangeWithSucBlock:(void (^)(id returnData))sucBlock
                                        failedBlock:(void (^)(NSError *error))failedBlock {
    [self readDataWithTaskID:mk_ai_taskReadFilterByBeaconMajorRangeOperation
                     cmdFlag:@"0421"
                    sucBlock:sucBlock
                 failedBlock:failedBlock];
}

+ (void)ai_readFilterByBeaconMinorRangeWithSucBlock:(void (^)(id returnData))sucBlock
                                        failedBlock:(void (^)(NSError *error))failedBlock {
    [self readDataWithTaskID:mk_ai_taskReadFilterByBeaconMinorRangeOperation
                     cmdFlag:@"0422"
                    sucBlock:sucBlock
                 failedBlock:failedBlock];
}

+ (void)ai_readFilterByBeaconUUIDWithSucBlock:(void (^)(id returnData))sucBlock
                                  failedBlock:(void (^)(NSError *error))failedBlock {
    [self readDataWithTaskID:mk_ai_taskReadFilterByBeaconUUIDOperation
                     cmdFlag:@"0423"
                    sucBlock:sucBlock
                 failedBlock:failedBlock];
}

+ (void)ai_readFilterByUIDStatusWithSucBlock:(void (^)(id returnData))sucBlock
                                 failedBlock:(void (^)(NSError *error))failedBlock {
    [self readDataWithTaskID:mk_ai_taskReadFilterByUIDStatusOperation
                     cmdFlag:@"0428"
                    sucBlock:sucBlock
                 failedBlock:failedBlock];
}

+ (void)ai_readFilterByUIDNamespaceIDWithSucBlock:(void (^)(id returnData))sucBlock
                                      failedBlock:(void (^)(NSError *error))failedBlock {
    [self readDataWithTaskID:mk_ai_taskReadFilterByUIDNamespaceIDOperation
                     cmdFlag:@"0429"
                    sucBlock:sucBlock
                 failedBlock:failedBlock];
}

+ (void)ai_readFilterByUIDInstanceIDWithSucBlock:(void (^)(id returnData))sucBlock
                                     failedBlock:(void (^)(NSError *error))failedBlock {
    [self readDataWithTaskID:mk_ai_taskReadFilterByUIDInstanceIDOperation
                     cmdFlag:@"042a"
                    sucBlock:sucBlock
                 failedBlock:failedBlock];
}

+ (void)ai_readFilterByURLStatusWithSucBlock:(void (^)(id returnData))sucBlock
                                 failedBlock:(void (^)(NSError *error))failedBlock {
    [self readDataWithTaskID:mk_ai_taskReadFilterByURLStatusOperation
                     cmdFlag:@"0430"
                    sucBlock:sucBlock
                 failedBlock:failedBlock];
}

+ (void)ai_readFilterByURLContentWithSucBlock:(void (^)(id returnData))sucBlock
                                  failedBlock:(void (^)(NSError *error))failedBlock {
    [self readDataWithTaskID:mk_ai_taskReadFilterByURLContentOperation
                     cmdFlag:@"0431"
                    sucBlock:sucBlock
                 failedBlock:failedBlock];
}

+ (void)ai_readFilterByTLMStatusWithSucBlock:(void (^)(id returnData))sucBlock
                                 failedBlock:(void (^)(NSError *error))failedBlock {
    [self readDataWithTaskID:mk_ai_taskReadFilterByTLMStatusOperation
                     cmdFlag:@"0438"
                    sucBlock:sucBlock
                 failedBlock:failedBlock];
}

+ (void)ai_readFilterByTLMVersionWithSucBlock:(void (^)(id returnData))sucBlock
                                  failedBlock:(void (^)(NSError *error))failedBlock {
    [self readDataWithTaskID:mk_ai_taskReadFilterByTLMVersionOperation
                     cmdFlag:@"0439"
                    sucBlock:sucBlock
                 failedBlock:failedBlock];
}

+ (void)ai_readFilterByBXPBeaconStatusWithSucBlock:(void (^)(id returnData))sucBlock
                                       failedBlock:(void (^)(NSError *error))failedBlock {
    [self readDataWithTaskID:mk_ai_taskReadFilterByBXPBeaconStatusOperation
                     cmdFlag:@"0440"
                    sucBlock:sucBlock
                 failedBlock:failedBlock];
}

+ (void)ai_readFilterByBXPBeaconMajorRangeWithSucBlock:(void (^)(id returnData))sucBlock
                                           failedBlock:(void (^)(NSError *error))failedBlock {
    [self readDataWithTaskID:mk_ai_taskReadFilterByBXPBeaconMajorRangeOperation
                     cmdFlag:@"0441"
                    sucBlock:sucBlock
                 failedBlock:failedBlock];
}

+ (void)ai_readFilterByBXPBeaconMinorRangeWithSucBlock:(void (^)(id returnData))sucBlock
                                           failedBlock:(void (^)(NSError *error))failedBlock {
    [self readDataWithTaskID:mk_ai_taskReadFilterByBXPBeaconMinorRangeOperation
                     cmdFlag:@"0442"
                    sucBlock:sucBlock
                 failedBlock:failedBlock];
}

+ (void)ai_readFilterByBXPBeaconUUIDWithSucBlock:(void (^)(id returnData))sucBlock
                                     failedBlock:(void (^)(NSError *error))failedBlock {
    [self readDataWithTaskID:mk_ai_taskReadFilterByBXPBeaconUUIDOperation
                     cmdFlag:@"0443"
                    sucBlock:sucBlock
                 failedBlock:failedBlock];
}

+ (void)ai_readBXPAccFilterStatusWithSucBlock:(void (^)(id returnData))sucBlock
                                  failedBlock:(void (^)(NSError *error))failedBlock {
    [self readDataWithTaskID:mk_ai_taskReadBXPAccFilterStatusOperation
                     cmdFlag:@"0450"
                    sucBlock:sucBlock
                 failedBlock:failedBlock];
}

+ (void)ai_readBXPTHFilterStatusWithSucBlock:(void (^)(id returnData))sucBlock
                                 failedBlock:(void (^)(NSError *error))failedBlock {
    [self readDataWithTaskID:mk_ai_taskReadBXPTHFilterStatusOperation
                     cmdFlag:@"0458"
                    sucBlock:sucBlock
                 failedBlock:failedBlock];
}

+ (void)ai_readFilterByBXPDeviceInfoStatusWithSucBlock:(void (^)(id returnData))sucBlock
                                           failedBlock:(void (^)(NSError *error))failedBlock {
    [self readDataWithTaskID:mk_ai_taskReadBXPDeviceInfoFilterStatusOperation
                     cmdFlag:@"0460"
                    sucBlock:sucBlock
                 failedBlock:failedBlock];
}

+ (void)ai_readBXPButtonFilterStatusWithSucBlock:(void (^)(id returnData))sucBlock
                                     failedBlock:(void (^)(NSError *error))failedBlock {
    [self readDataWithTaskID:mk_ai_taskReadBXPButtonFilterStatusOperation
                     cmdFlag:@"0468"
                    sucBlock:sucBlock
                 failedBlock:failedBlock];
}

+ (void)ai_readBXPButtonAlarmFilterStatusWithSucBlock:(void (^)(id returnData))sucBlock
                                          failedBlock:(void (^)(NSError *error))failedBlock {
    [self readDataWithTaskID:mk_ai_taskReadBXPButtonAlarmFilterStatusOperation
                     cmdFlag:@"0469"
                    sucBlock:sucBlock
                 failedBlock:failedBlock];
}

+ (void)ai_readFilterByBXPTagIDStatusWithSucBlock:(void (^)(id returnData))sucBlock
                                      failedBlock:(void (^)(NSError *error))failedBlock {
    [self readDataWithTaskID:mk_ai_taskReadFilterByBXPTagIDStatusOperation
                     cmdFlag:@"0470"
                    sucBlock:sucBlock
                 failedBlock:failedBlock];
}

+ (void)ai_readPreciseMatchTagIDStatusWithSucBlock:(void (^)(id returnData))sucBlock
                                       failedBlock:(void (^)(NSError *error))failedBlock {
    [self readDataWithTaskID:mk_ai_taskReadPreciseMatchTagIDStatusOperation
                     cmdFlag:@"0471"
                    sucBlock:sucBlock
                 failedBlock:failedBlock];
}

+ (void)ai_readReverseFilterTagIDStatusWithSucBlock:(void (^)(id returnData))sucBlock
                                        failedBlock:(void (^)(NSError *error))failedBlock {
    [self readDataWithTaskID:mk_ai_taskReadReverseFilterTagIDStatusOperation
                     cmdFlag:@"0472"
                    sucBlock:sucBlock
                 failedBlock:failedBlock];
}

+ (void)ai_readFilterBXPTagIDListWithSucBlock:(void (^)(id returnData))sucBlock
                                  failedBlock:(void (^)(NSError *error))failedBlock {
    [self readDataWithTaskID:mk_ai_taskReadFilterBXPTagIDListOperation
                     cmdFlag:@"0473"
                    sucBlock:sucBlock
                 failedBlock:failedBlock];
}

+ (void)ai_readFilterBXPTofStatusWithSucBlock:(void (^)(id returnData))sucBlock
                                  failedBlock:(void (^)(NSError *error))failedBlock {
    [self readDataWithTaskID:mk_ai_taskReadFilterBXPTofStatusOperation
                     cmdFlag:@"0478"
                    sucBlock:sucBlock
                 failedBlock:failedBlock];
}

+ (void)ai_readFilterBXPTofMfgCodeListWithSucBlock:(void (^)(id returnData))sucBlock
                                       failedBlock:(void (^)(NSError *error))failedBlock {
    [self readDataWithTaskID:mk_ai_taskReadFilterBXPTofMfgCodeListOperation
                     cmdFlag:@"0479"
                    sucBlock:sucBlock
                 failedBlock:failedBlock];
}

+ (void)ai_readFilterByPirStatusWithSucBlock:(void (^)(id returnData))sucBlock
                                 failedBlock:(void (^)(NSError *error))failedBlock {
    [self readDataWithTaskID:mk_ai_taskReadFilterByPirStatusOperation
                     cmdFlag:@"0480"
                    sucBlock:sucBlock
                 failedBlock:failedBlock];
}

+ (void)ai_readFilterByPirDetectionStatusWithSucBlock:(void (^)(id returnData))sucBlock
                                          failedBlock:(void (^)(NSError *error))failedBlock {
    [self readDataWithTaskID:mk_ai_taskReadFilterByPirDetectionStatusOperation
                     cmdFlag:@"0481"
                    sucBlock:sucBlock
                 failedBlock:failedBlock];
}

+ (void)ai_readFilterByPirSensorSensitivityWithSucBlock:(void (^)(id returnData))sucBlock
                                            failedBlock:(void (^)(NSError *error))failedBlock {
    [self readDataWithTaskID:mk_ai_taskReadFilterByPirSensorSensitivityOperation
                     cmdFlag:@"0482"
                    sucBlock:sucBlock
                 failedBlock:failedBlock];
}

+ (void)ai_readFilterByPirDoorStatusWithSucBlock:(void (^)(id returnData))sucBlock
                                     failedBlock:(void (^)(NSError *error))failedBlock {
    [self readDataWithTaskID:mk_ai_taskReadFilterByPirDoorStatusOperation
                     cmdFlag:@"0483"
                    sucBlock:sucBlock
                 failedBlock:failedBlock];
}

+ (void)ai_readFilterByPirDelayResponseStatusWithSucBlock:(void (^)(id returnData))sucBlock
                                              failedBlock:(void (^)(NSError *error))failedBlock {
    [self readDataWithTaskID:mk_ai_taskReadFilterByPirDelayResponseStatusOperation
                     cmdFlag:@"0484"
                    sucBlock:sucBlock
                 failedBlock:failedBlock];
}

+ (void)ai_readFilterByPirMajorRangeWithSucBlock:(void (^)(id returnData))sucBlock
                                     failedBlock:(void (^)(NSError *error))failedBlock {
    [self readDataWithTaskID:mk_ai_taskReadFilterByPirMajorRangeOperation
                     cmdFlag:@"0485"
                    sucBlock:sucBlock
                 failedBlock:failedBlock];
}

+ (void)ai_readFilterByNanoBeaconStatusWithSucBlock:(void (^)(id returnData))sucBlock
                                        failedBlock:(void (^)(NSError *error))failedBlock {
    [self readDataWithTaskID:mk_ai_taskReadFilterByNanoBeaconStatusOperation
                     cmdFlag:@"0490"
                    sucBlock:sucBlock
                 failedBlock:failedBlock];
}

+ (void)ai_readFilterByNanoBeaconAdvTypeWithSucBlock:(void (^)(id returnData))sucBlock
                                         failedBlock:(void (^)(NSError *error))failedBlock {
    [self readDataWithTaskID:mk_ai_taskReadFilterByNanoBeaconAdvTypeOperation
                     cmdFlag:@"0491"
                    sucBlock:sucBlock
                 failedBlock:failedBlock];
}

+ (void)ai_readFilterByNanoBeaconTriggerStatusWithSucBlock:(void (^)(id returnData))sucBlock
                                               failedBlock:(void (^)(NSError *error))failedBlock {
    [self readDataWithTaskID:mk_ai_taskReadFilterByNanoBeaconTriggerStatusOperation
                     cmdFlag:@"0492"
                    sucBlock:sucBlock
                 failedBlock:failedBlock];
}

+ (void)ai_readFilterByPirMinorRangeWithSucBlock:(void (^)(id returnData))sucBlock
                                     failedBlock:(void (^)(NSError *error))failedBlock {
    [self readDataWithTaskID:mk_ai_taskReadFilterByPirMinorRangeOperation
                     cmdFlag:@"0486"
                    sucBlock:sucBlock
                 failedBlock:failedBlock];
}

+ (void)ai_readFilterByOtherStatusWithSucBlock:(void (^)(id returnData))sucBlock
                                   failedBlock:(void (^)(NSError *error))failedBlock {
    [self readDataWithTaskID:mk_ai_taskReadFilterByOtherStatusOperation
                     cmdFlag:@"04f8"
                    sucBlock:sucBlock
                 failedBlock:failedBlock];
}

+ (void)ai_readFilterByOtherRelationshipWithSucBlock:(void (^)(id returnData))sucBlock
                                         failedBlock:(void (^)(NSError *error))failedBlock {
    [self readDataWithTaskID:mk_ai_taskReadFilterByOtherRelationshipOperation
                     cmdFlag:@"04f9"
                    sucBlock:sucBlock
                 failedBlock:failedBlock];
}

+ (void)ai_readFilterByOtherConditionsWithSucBlock:(void (^)(id returnData))sucBlock
                                       failedBlock:(void (^)(NSError *error))failedBlock {
    [self readDataWithTaskID:mk_ai_taskReadFilterByOtherConditionsOperation
                     cmdFlag:@"04fa"
                    sucBlock:sucBlock
                 failedBlock:failedBlock];
}

#pragma mark **************************************** LoRaWAN ************************************************

+ (void)ai_readLorawanNetworkStatusWithSucBlock:(void (^)(id returnData))sucBlock
                                    failedBlock:(void (^)(NSError *error))failedBlock {
    [self readDataWithTaskID:mk_ai_taskReadLorawanNetworkStatusOperation
                     cmdFlag:@"0500"
                    sucBlock:sucBlock
                 failedBlock:failedBlock];
}

+ (void)ai_readLorawanRegionWithSucBlock:(void (^)(id returnData))sucBlock
                             failedBlock:(void (^)(NSError *error))failedBlock {
    [self readDataWithTaskID:mk_ai_taskReadLorawanRegionOperation
                     cmdFlag:@"0501"
                    sucBlock:sucBlock
                 failedBlock:failedBlock];
}

+ (void)ai_readLorawanModemWithSucBlock:(void (^)(id returnData))sucBlock
                            failedBlock:(void (^)(NSError *error))failedBlock {
    [self readDataWithTaskID:mk_ai_taskReadLorawanModemOperation
                     cmdFlag:@"0502"
                    sucBlock:sucBlock
                 failedBlock:failedBlock];
}

+ (void)ai_readLorawanDEVEUIWithSucBlock:(void (^)(id returnData))sucBlock
                             failedBlock:(void (^)(NSError *error))failedBlock {
    [self readDataWithTaskID:mk_ai_taskReadLorawanDEVEUIOperation
                     cmdFlag:@"0503"
                    sucBlock:sucBlock
                 failedBlock:failedBlock];
}

+ (void)ai_readLorawanAPPEUIWithSucBlock:(void (^)(id returnData))sucBlock
                             failedBlock:(void (^)(NSError *error))failedBlock {
    [self readDataWithTaskID:mk_ai_taskReadLorawanAPPEUIOperation
                     cmdFlag:@"0504"
                    sucBlock:sucBlock
                 failedBlock:failedBlock];
}

+ (void)ai_readLorawanAPPKEYWithSucBlock:(void (^)(id returnData))sucBlock
                             failedBlock:(void (^)(NSError *error))failedBlock {
    [self readDataWithTaskID:mk_ai_taskReadLorawanAPPKEYOperation
                     cmdFlag:@"0505"
                    sucBlock:sucBlock
                 failedBlock:failedBlock];
}

+ (void)ai_readLorawanDEVADDRWithSucBlock:(void (^)(id returnData))sucBlock
                              failedBlock:(void (^)(NSError *error))failedBlock {
    [self readDataWithTaskID:mk_ai_taskReadLorawanDEVADDROperation
                     cmdFlag:@"0506"
                    sucBlock:sucBlock
                 failedBlock:failedBlock];
}

+ (void)ai_readLorawanAPPSKEYWithSucBlock:(void (^)(id returnData))sucBlock
                              failedBlock:(void (^)(NSError *error))failedBlock {
    [self readDataWithTaskID:mk_ai_taskReadLorawanAPPSKEYOperation
                     cmdFlag:@"0507"
                    sucBlock:sucBlock
                 failedBlock:failedBlock];
}

+ (void)ai_readLorawanNWKSKEYWithSucBlock:(void (^)(id returnData))sucBlock
                              failedBlock:(void (^)(NSError *error))failedBlock {
    [self readDataWithTaskID:mk_ai_taskReadLorawanNWKSKEYOperation
                     cmdFlag:@"0508"
                    sucBlock:sucBlock
                 failedBlock:failedBlock];
}

+ (void)ai_readLorawanClassTypeWithSucBlock:(void (^)(id returnData))sucBlock
                                failedBlock:(void (^)(NSError *error))failedBlock {
    [self readDataWithTaskID:mk_ai_taskReadLorawanClassTypeOperation
                     cmdFlag:@"0509"
                    sucBlock:sucBlock
                 failedBlock:failedBlock];
}

+ (void)ai_readLorawanADRACKLimitWithSucBlock:(void (^)(id returnData))sucBlock
                                  failedBlock:(void (^)(NSError *error))failedBlock {
    [self readDataWithTaskID:mk_ai_taskReadLorawanADRACKLimitOperation
                     cmdFlag:@"050a"
                    sucBlock:sucBlock
                 failedBlock:failedBlock];
}

+ (void)ai_readLorawanADRACKDelayWithSucBlock:(void (^)(id returnData))sucBlock
                                  failedBlock:(void (^)(NSError *error))failedBlock {
    [self readDataWithTaskID:mk_ai_taskReadLorawanADRACKDelayOperation
                     cmdFlag:@"050b"
                    sucBlock:sucBlock
                 failedBlock:failedBlock];
}

+ (void)ai_readLorawanCHWithSucBlock:(void (^)(id returnData))sucBlock
                         failedBlock:(void (^)(NSError *error))failedBlock {
    [self readDataWithTaskID:mk_ai_taskReadLorawanCHOperation
                     cmdFlag:@"0520"
                    sucBlock:sucBlock
                 failedBlock:failedBlock];
}

+ (void)ai_readLorawanDRWithSucBlock:(void (^)(id returnData))sucBlock
                         failedBlock:(void (^)(NSError *error))failedBlock {
    [self readDataWithTaskID:mk_ai_taskReadLorawanDROperation
                     cmdFlag:@"0521"
                    sucBlock:sucBlock
                 failedBlock:failedBlock];
}

+ (void)ai_readLorawanUplinkStrategyWithSucBlock:(void (^)(id returnData))sucBlock
                                     failedBlock:(void (^)(NSError *error))failedBlock {
    [self readDataWithTaskID:mk_ai_taskReadLorawanUplinkStrategyOperation
                     cmdFlag:@"0522"
                    sucBlock:sucBlock
                 failedBlock:failedBlock];
}

+ (void)ai_readLorawanDutyCycleStatusWithSucBlock:(void (^)(id returnData))sucBlock
                                      failedBlock:(void (^)(NSError *error))failedBlock {
    [self readDataWithTaskID:mk_ai_taskReadLorawanDutyCycleStatusOperation
                     cmdFlag:@"0523"
                    sucBlock:sucBlock
                 failedBlock:failedBlock];
}

+ (void)ai_readMulticaseGroupStatusWithSucBlock:(void (^)(id returnData))sucBlock
                                    failedBlock:(void (^)(NSError *error))failedBlock {
    [self readDataWithTaskID:mk_ai_taskReadMulticaseGroupStatusOperation
                     cmdFlag:@"0530"
                    sucBlock:sucBlock
                 failedBlock:failedBlock];
}

+ (void)ai_readMcAddrWithSucBlock:(void (^)(id returnData))sucBlock
                      failedBlock:(void (^)(NSError *error))failedBlock {
    [self readDataWithTaskID:mk_ai_taskReadMcAddrOperation
                     cmdFlag:@"0531"
                    sucBlock:sucBlock
                 failedBlock:failedBlock];
}

+ (void)ai_readMcAppSkeyWithSucBlock:(void (^)(id returnData))sucBlock
                         failedBlock:(void (^)(NSError *error))failedBlock {
    [self readDataWithTaskID:mk_ai_taskReadMcAppSkeyOperation
                     cmdFlag:@"0532"
                    sucBlock:sucBlock
                 failedBlock:failedBlock];
}

+ (void)ai_readMcNwkSkeyWithSucBlock:(void (^)(id returnData))sucBlock
                         failedBlock:(void (^)(NSError *error))failedBlock {
    [self readDataWithTaskID:mk_ai_taskReadMcNwkSkeyOperation
                     cmdFlag:@"0533"
                    sucBlock:sucBlock
                 failedBlock:failedBlock];
}

+ (void)ai_readLorawanTimeSyncIntervalWithSucBlock:(void (^)(id returnData))sucBlock
                                       failedBlock:(void (^)(NSError *error))failedBlock {
    [self readDataWithTaskID:mk_ai_taskReadLorawanDevTimeSyncIntervalOperation
                     cmdFlag:@"0540"
                    sucBlock:sucBlock
                 failedBlock:failedBlock];
}

+ (void)ai_readLorawanNetworkCheckIntervalWithSucBlock:(void (^)(id returnData))sucBlock
                                           failedBlock:(void (^)(NSError *error))failedBlock {
    [self readDataWithTaskID:mk_ai_taskReadLorawanNetworkCheckIntervalOperation
                     cmdFlag:@"0541"
                    sucBlock:sucBlock
                 failedBlock:failedBlock];
}

+ (void)ai_readDeviceInfoMessageTypeWithSucBlock:(void (^)(id returnData))sucBlock
                                     failedBlock:(void (^)(NSError *error))failedBlock {
    [self readDataWithTaskID:mk_ai_taskReadDeviceInfoMessageTypeOperation
                     cmdFlag:@"0550"
                    sucBlock:sucBlock
                 failedBlock:failedBlock];
}

+ (void)ai_readHeartbeatMessageTypeWithSucBlock:(void (^)(id returnData))sucBlock
                                    failedBlock:(void (^)(NSError *error))failedBlock {
    [self readDataWithTaskID:mk_ai_taskReadHeartbeatMessageTypeOperation
                     cmdFlag:@"0551"
                    sucBlock:sucBlock
                 failedBlock:failedBlock];
}

+ (void)ai_readLowPowerMessageTypeWithSucBlock:(void (^)(id returnData))sucBlock
                                   failedBlock:(void (^)(NSError *error))failedBlock {
    [self readDataWithTaskID:mk_ai_taskReadLowPowerMessageTypeOperation
                     cmdFlag:@"0552"
                    sucBlock:sucBlock
                 failedBlock:failedBlock];
}

+ (void)ai_readEventMessageTypeWithSucBlock:(void (^)(id returnData))sucBlock
                                failedBlock:(void (^)(NSError *error))failedBlock {
    [self readDataWithTaskID:mk_ai_taskReadEventMessageTypeOperation
                     cmdFlag:@"0554"
                    sucBlock:sucBlock
                 failedBlock:failedBlock];
}

+ (void)ai_readPositioningPayloadDataWithSucBlock:(void (^)(id returnData))sucBlock
                                      failedBlock:(void (^)(NSError *error))failedBlock {
    [self readDataWithTaskID:mk_ai_taskReadPositioningPayloadDataOperation
                     cmdFlag:@"0555"
                    sucBlock:sucBlock
                 failedBlock:failedBlock];
}

+ (void)ai_readGPSLimitPayloadDataWithSucBlock:(void (^)(id returnData))sucBlock
                                   failedBlock:(void (^)(NSError *error))failedBlock {
    [self readDataWithTaskID:mk_ai_taskReadGPSLimitPayloadDataOperation
                     cmdFlag:@"055b"
                    sucBlock:sucBlock
                 failedBlock:failedBlock];
}

+ (void)ai_readBeaconMessageTypeWithSucBlock:(void (^)(id returnData))sucBlock
                                 failedBlock:(void (^)(NSError *error))failedBlock {
    [self readDataWithTaskID:mk_ai_taskReadBeaconMessageTypeOperation
                     cmdFlag:@"055c"
                    sucBlock:sucBlock
                 failedBlock:failedBlock];
}

+ (void)ai_readAlarmMessageTypeWithSucBlock:(void (^)(id returnData))sucBlock
                                failedBlock:(void (^)(NSError *error))failedBlock {
    [self readDataWithTaskID:mk_ai_taskReadAlarmMessageTypeOperation
                     cmdFlag:@"055e"
                    sucBlock:sucBlock
                 failedBlock:failedBlock];
}

+ (void)ai_readGatewayMessageTypeWithSucBlock:(void (^)(id returnData))sucBlock
                                  failedBlock:(void (^)(NSError *error))failedBlock {
    [self readDataWithTaskID:mk_ai_taskReadGatewayMessageTypeOperation
                     cmdFlag:@"055f"
                    sucBlock:sucBlock
                 failedBlock:failedBlock];
}

#pragma mark *************************Other application***********************
+ (void)ai_readTHFunctionStatusWithSucBlock:(void (^)(id returnData))sucBlock
                                failedBlock:(void (^)(NSError *error))failedBlock {
    [self readDataWithTaskID:mk_ai_taskReadTHFunctionStatusOperation
                     cmdFlag:@"0650"
                    sucBlock:sucBlock
                 failedBlock:failedBlock];
}

+ (void)ai_readTHSampleRateWithSucBlock:(void (^)(id returnData))sucBlock
                            failedBlock:(void (^)(NSError *error))failedBlock {
    [self readDataWithTaskID:mk_ai_taskReadTHSampleRateOperation
                     cmdFlag:@"0651"
                    sucBlock:sucBlock
                 failedBlock:failedBlock];
}

#pragma mark *************************Scan Params***********************
+ (void)ai_readScanReportStrategiesWithSucBlock:(void (^)(id returnData))sucBlock
                                    failedBlock:(void (^)(NSError *error))failedBlock {
    [self readDataWithTaskID:mk_ai_taskReadScanReportStrategiesOperation
                     cmdFlag:@"0701"
                    sucBlock:sucBlock
                 failedBlock:failedBlock];
}

+ (void)ai_readDuplicateDataFilterWithSucBlock:(void (^)(id returnData))sucBlock
                                   failedBlock:(void (^)(NSError *error))failedBlock {
    [self readDataWithTaskID:mk_ai_taskReadDuplicateDataFilterOperation
                     cmdFlag:@"0702"
                    sucBlock:sucBlock
                 failedBlock:failedBlock];
}

+ (void)ai_readDataRetentionStrategyWithSucBlock:(void (^)(id returnData))sucBlock
                                     failedBlock:(void (^)(NSError *error))failedBlock {
    [self readDataWithTaskID:mk_ai_taskReadDataRetentionStrategyOperation
                     cmdFlag:@"0703"
                    sucBlock:sucBlock
                 failedBlock:failedBlock];
}

+ (void)ai_readReportDataMaxLengthWithSucBlock:(void (^)(id returnData))sucBlock
                                   failedBlock:(void (^)(NSError *error))failedBlock {
    [self readDataWithTaskID:mk_ai_taskReadReportDataMaxLengthOperation
                     cmdFlag:@"0704"
                    sucBlock:sucBlock
                 failedBlock:failedBlock];
}

+ (void)ai_readBXPUploadBroadcastWithSucBlock:(void (^)(id returnData))sucBlock
                                  failedBlock:(void (^)(NSError *error))failedBlock {
    [self readDataWithTaskID:mk_ai_taskReadBXPUploadBroadcastOperation
                     cmdFlag:@"0705"
                    sucBlock:sucBlock
                 failedBlock:failedBlock];
}

+ (void)ai_readAlarmDuplicateDataFilterWithSucBlock:(void (^)(id returnData))sucBlock
                                        failedBlock:(void (^)(NSError *error))failedBlock {
    [self readDataWithTaskID:mk_ai_taskReadAlarmDuplicateDataFilterOperation
                     cmdFlag:@"0706"
                    sucBlock:sucBlock
                 failedBlock:failedBlock];
}

+ (void)ai_readAlarmDuplicateDataCycleWithSucBlock:(void (^)(id returnData))sucBlock
                                       failedBlock:(void (^)(NSError *error))failedBlock {
    [self readDataWithTaskID:mk_ai_taskReadAlarmDuplicateDataCycleOperation
                     cmdFlag:@"0707"
                    sucBlock:sucBlock
                 failedBlock:failedBlock];
}

+ (void)ai_readAlarmSwitchStatusWithSucBlock:(void (^)(id returnData))sucBlock
                                 failedBlock:(void (^)(NSError *error))failedBlock {
    [self readDataWithTaskID:mk_ai_taskReadAlarmSwitchStatusOperation
                     cmdFlag:@"0708"
                    sucBlock:sucBlock
                 failedBlock:failedBlock];
}

+ (void)ai_readTimingScanImmediatelyReportDurationWithSucBlock:(void (^)(id returnData))sucBlock
                                                   failedBlock:(void (^)(NSError *error))failedBlock {
    [self readDataWithTaskID:mk_ai_taskReadTimingScanImmediatelyReportDurationOperation
                     cmdFlag:@"0710"
                    sucBlock:sucBlock
                 failedBlock:failedBlock];
}

+ (void)ai_readTimingScanImmediatelyReportTimePointWithSucBlock:(void (^)(id returnData))sucBlock
                                                    failedBlock:(void (^)(NSError * error))failedBlock {
    [self readDataWithTaskID:mk_ai_taskReadTimingScanImmediatelyReportTimePointOperation
                     cmdFlag:@"0711"
                    sucBlock:sucBlock
                 failedBlock:failedBlock];
}

+ (void)ai_readPeriodicScanImmediatelyReportParamsWithSucBlock:(void (^)(id returnData))sucBlock
                                                   failedBlock:(void (^)(NSError * error))failedBlock {
    [self readDataWithTaskID:mk_ai_taskReadPeriodicScanImmediatelyReportParamsOperation
                     cmdFlag:@"0718"
                    sucBlock:sucBlock
                 failedBlock:failedBlock];
}

+ (void)ai_readScanAlwaysOnPeriodicReportIntervalWithSucBlock:(void (^)(id returnData))sucBlock
                                                  failedBlock:(void (^)(NSError * error))failedBlock {
    [self readDataWithTaskID:mk_ai_taskReadScanAlwaysOnPeriodicReportIntervalOperation
                     cmdFlag:@"0720"
                    sucBlock:sucBlock
                 failedBlock:failedBlock];
}

+ (void)ai_readPeriodicScanPeriodicReportParamsWithSucBlock:(void (^)(id returnData))sucBlock
                                                failedBlock:(void (^)(NSError * error))failedBlock {
    [self readDataWithTaskID:mk_ai_taskReadPeriodicScanPeriodicReportParamsOperation
                     cmdFlag:@"0728"
                    sucBlock:sucBlock
                 failedBlock:failedBlock];
}

+ (void)ai_readScanAlwaysOnTimingReportTimePointWithSucBlock:(void (^)(id returnData))sucBlock
                                                 failedBlock:(void (^)(NSError * error))failedBlock {
    [self readDataWithTaskID:mk_ai_taskReadScanAlwaysOnTimingReportTimePointOperation
                     cmdFlag:@"0730"
                    sucBlock:sucBlock
                 failedBlock:failedBlock];
}

+ (void)ai_readTimingScanTimingReportDurationWithSucBlock:(void (^)(id returnData))sucBlock
                                              failedBlock:(void (^)(NSError * error))failedBlock {
    [self readDataWithTaskID:mk_ai_taskReadTimingScanTimingReportDurationOperation
                     cmdFlag:@"0738"
                    sucBlock:sucBlock
                 failedBlock:failedBlock];
}

+ (void)ai_readTimingScanTimingReportScanTimePointWithSucBlock:(void (^)(id returnData))sucBlock
                                                   failedBlock:(void (^)(NSError * error))failedBlock {
    [self readDataWithTaskID:mk_ai_taskReadTimingScanTimingReportScanTimePointOperation
                     cmdFlag:@"0739"
                    sucBlock:sucBlock
                 failedBlock:failedBlock];
}

+ (void)ai_readTimingScanTimingReportReportTimePointWithSucBlock:(void (^)(id returnData))sucBlock
                                                     failedBlock:(void (^)(NSError * error))failedBlock {
    [self readDataWithTaskID:mk_ai_taskReadTimingScanTimingReportReportTimePointOperation
                     cmdFlag:@"073a"
                    sucBlock:sucBlock
                 failedBlock:failedBlock];
}

+ (void)ai_readPeriodicScanTimingReportParamsWithSucBlock:(void (^)(id returnData))sucBlock
                                              failedBlock:(void (^)(NSError * error))failedBlock {
    [self readDataWithTaskID:mk_ai_taskReadPeriodicScanTimingReportParamsOperation
                     cmdFlag:@"0740"
                    sucBlock:sucBlock
                 failedBlock:failedBlock];
}

+ (void)ai_readPeriodicScanTimingReportReportTimePointWithSucBlock:(void (^)(id returnData))sucBlock
                                                       failedBlock:(void (^)(NSError * error))failedBlock {
    [self readDataWithTaskID:mk_ai_taskReadPeriodicScanTimingReportReportTimePointOperation
                     cmdFlag:@"0741"
                    sucBlock:sucBlock
                 failedBlock:failedBlock];
}

+ (void)ai_readBeaconContentWithSucBlock:(void (^)(id returnData))sucBlock
                             failedBlock:(void (^)(NSError * error))failedBlock {
    [self readDataWithTaskID:mk_ai_taskReadBeaconContentOperation
                     cmdFlag:@"0750"
                    sucBlock:sucBlock
                 failedBlock:failedBlock];
}

+ (void)ai_readUIDContentWithSucBlock:(void (^)(id returnData))sucBlock
                          failedBlock:(void (^)(NSError * error))failedBlock {
    [self readDataWithTaskID:mk_ai_taskReadUIDContentOperation
                     cmdFlag:@"0751"
                    sucBlock:sucBlock
                 failedBlock:failedBlock];
}

+ (void)ai_readURLContentWithSucBlock:(void (^)(id returnData))sucBlock
                          failedBlock:(void (^)(NSError * error))failedBlock {
    [self readDataWithTaskID:mk_ai_taskReadURLContentOperation
                     cmdFlag:@"0752"
                    sucBlock:sucBlock
                 failedBlock:failedBlock];
}

+ (void)ai_readTLMContentWithSucBlock:(void (^)(id returnData))sucBlock
                          failedBlock:(void (^)(NSError * error))failedBlock {
    [self readDataWithTaskID:mk_ai_taskReadTLMContentOperation
                     cmdFlag:@"0753"
                    sucBlock:sucBlock
                 failedBlock:failedBlock];
}

+ (void)ai_readBXPACCContentWithSucBlock:(void (^)(id returnData))sucBlock
                             failedBlock:(void (^)(NSError * error))failedBlock {
    [self readDataWithTaskID:mk_ai_taskReadBXPACCContentOperation
                     cmdFlag:@"0754"
                    sucBlock:sucBlock
                 failedBlock:failedBlock];
}

+ (void)ai_readBXPTHContentWithSucBlock:(void (^)(id returnData))sucBlock
                            failedBlock:(void (^)(NSError * error))failedBlock {
    [self readDataWithTaskID:mk_ai_taskReadBXPTHContentOperation
                     cmdFlag:@"0755"
                    sucBlock:sucBlock
                 failedBlock:failedBlock];
}

+ (void)ai_readBXPDeviceInfoContentWithSucBlock:(void (^)(id returnData))sucBlock
                                    failedBlock:(void (^)(NSError * error))failedBlock {
    [self readDataWithTaskID:mk_ai_taskReadBXPDeviceInfoContentOperation
                     cmdFlag:@"0756"
                    sucBlock:sucBlock
                 failedBlock:failedBlock];
}

+ (void)ai_readBXPTagContentWithSucBlock:(void (^)(id returnData))sucBlock
                             failedBlock:(void (^)(NSError * error))failedBlock {
    [self readDataWithTaskID:mk_ai_taskReadBXPTagContentOperation
                     cmdFlag:@"0757"
                    sucBlock:sucBlock
                 failedBlock:failedBlock];
}

+ (void)ai_readBXPTofContentWithSucBlock:(void (^)(id returnData))sucBlock
                             failedBlock:(void (^)(NSError * error))failedBlock {
    [self readDataWithTaskID:mk_ai_taskReadBXPTofContentOperation
                     cmdFlag:@"0759"
                    sucBlock:sucBlock
                 failedBlock:failedBlock];
}

+ (void)ai_readBXPPirContentWithSucBlock:(void (^)(id returnData))sucBlock
                             failedBlock:(void (^)(NSError * error))failedBlock {
    [self readDataWithTaskID:mk_ai_taskReadBXPPirContentOperation
                     cmdFlag:@"075a"
                    sucBlock:sucBlock
                 failedBlock:failedBlock];
}

+ (void)ai_readBXPBeaconContentWithSucBlock:(void (^)(id returnData))sucBlock
                                failedBlock:(void (^)(NSError * error))failedBlock {
    [self readDataWithTaskID:mk_ai_taskReadBXPBeaconContentOperation
                     cmdFlag:@"075b"
                    sucBlock:sucBlock
                 failedBlock:failedBlock];
}

+ (void)ai_readBXPButtonContentWithSucBlock:(void (^)(id returnData))sucBlock
                                failedBlock:(void (^)(NSError * error))failedBlock {
    [self readDataWithTaskID:mk_ai_taskReadBXPButtonContentOperation
                     cmdFlag:@"075c"
                    sucBlock:sucBlock
                 failedBlock:failedBlock];
}

+ (void)ai_readNanoBeaconContentWithSucBlock:(void (^)(id returnData))sucBlock
                                 failedBlock:(void (^)(NSError * error))failedBlock {
    [self readDataWithTaskID:mk_ai_taskReadNanoBeaconContentOperation
                     cmdFlag:@"075d"
                    sucBlock:sucBlock
                 failedBlock:failedBlock];
}

+ (void)ai_readOtherTypeContentWithSucBlock:(void (^)(id returnData))sucBlock
                                failedBlock:(void (^)(NSError * error))failedBlock {
    [self readDataWithTaskID:mk_ai_taskReadOtherTypeContentOperation
                     cmdFlag:@"0770"
                    sucBlock:sucBlock
                 failedBlock:failedBlock];
}

+ (void)ai_readOtherBlockOptionsWithSucBlock:(void (^)(id returnData))sucBlock
                                 failedBlock:(void (^)(NSError *error))failedBlock {
    [self readDataWithTaskID:mk_ai_taskReadOtherBlockOptionsOperation
                     cmdFlag:@"0771"
                    sucBlock:sucBlock
                 failedBlock:failedBlock];
}

#pragma mark ****************************************蓝牙定位参数************************************************

+ (void)ai_readGpsExtremeModeWithSucBlock:(void (^)(id returnData))sucBlock
                              failedBlock:(void (^)(NSError *error))failedBlock {
    [self readDataWithTaskID:mk_ai_taskReadGpsExtremeModeOperation
                     cmdFlag:@"0801"
                    sucBlock:sucBlock
                 failedBlock:failedBlock];
}

+ (void)ai_readGPSFixPositioningTimeoutWithSucBlock:(void (^)(id returnData))sucBlock
                                        failedBlock:(void (^)(NSError *error))failedBlock {
    [self readDataWithTaskID:mk_ai_taskReadGPSFixPositioningTimeoutOperation
                     cmdFlag:@"0830"
                    sucBlock:sucBlock
                 failedBlock:failedBlock];
}

+ (void)ai_readGPSFixPDOPWithSucBlock:(void (^)(id returnData))sucBlock
                          failedBlock:(void (^)(NSError *error))failedBlock {
    [self readDataWithTaskID:mk_ai_taskReadGPSFixPDOPOperation
                     cmdFlag:@"0831"
                    sucBlock:sucBlock
                 failedBlock:failedBlock];
}

#pragma mark - private method

+ (void)readDataWithTaskID:(mk_ai_taskOperationID)taskID
                   cmdFlag:(NSString *)flag
                  sucBlock:(void (^)(id returnData))sucBlock
               failedBlock:(void (^)(NSError *error))failedBlock {
    NSString *commandString = [NSString stringWithFormat:@"%@%@%@",@"ed00",flag,@"00"];
    [centralManager addTaskWithTaskID:taskID
                       characteristic:peripheral.ai_custom
                          commandData:commandString
                         successBlock:sucBlock
                         failureBlock:failedBlock];
}

@end

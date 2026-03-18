
typedef NS_ENUM(NSInteger, mk_ai_taskOperationID) {
    mk_ai_defaultTaskOperationID,
    
#pragma mark - Read
    mk_ai_taskReadDeviceModelOperation,        //读取产品型号
    mk_ai_taskReadFirmwareOperation,           //读取固件版本
    mk_ai_taskReadHardwareOperation,           //读取硬件类型
    mk_ai_taskReadSoftwareOperation,           //读取软件版本
    mk_ai_taskReadManufacturerOperation,       //读取厂商信息
    mk_ai_taskReadDeviceTypeOperation,         //读取产品类型
    
#pragma mark - 密码特征
    mk_ai_connectPasswordOperation,             //连接设备时候发送密码
    
#pragma mark - 系统参数
    mk_ai_taskReadMacAddressOperation,          //读取Mac地址
    mk_ai_taskReadLowPowerStatusOperation,      //读取低电状态
    mk_ai_taskReadTimeZoneOperation,            //读取时区
    mk_ai_taskReadHeartbeatIntervalOperation,   //读取心跳间隔
    mk_ai_taskReadIndicatorSettingsOperation,   //读取指示灯开关
    mk_ai_taskReadMagnetTurnOnMethodOperation,  //读取磁铁开关机方式选择
    mk_ai_taskReadTurnOffDeviceByButtonStatusOperation,         //读取按键关机功能
    mk_ai_taskReadShutDownPayloadStatusOperation,               //读取关机信息包开关
    mk_ai_taskReadThreeAxisWakeupConditionsOperation,       //读取三轴唤醒条件
    mk_ai_taskReadThreeAxisMotionParametersOperation,       //读取运动检测判断条件
    mk_ai_taskReadContinuityTransferFunctionStatusOperation,        //定期断电续传功能开关
    mk_ai_taskReadBatteryVoltageOperation,              //读取电池电压
    mk_ai_taskReadPCBAStatusOperation,              //读取产测状态
    mk_ai_taskReadSelftestStatusOperation,          //读取自检故障原因
    mk_ai_taskReadTemperatureOperation,             //读取温度
    mk_ai_taskReadHumidityOperation,                //读取湿度
    mk_ai_taskReadSolarBoardChargingCurrentOperation,   //读取太阳能板充电电流
    
#pragma mark - 电池管理参数
    mk_ai_taskReadBatteryInformationOperation,      //读取电池电量消耗
    mk_ai_taskReadLastCycleBatteryInformationOperation, //读取上一周期电池电量消耗
    mk_ai_taskReadAllCycleBatteryInformationOperation,  //读取所有周期电池电量消耗
    mk_ai_taskReadLowPowerPromptOperation,          //读取低电百分比
    mk_ai_taskReadLowPowerPayloadStatusOperation,   //读取低电触发心跳开关状态
    mk_ai_taskReadLowPowerPayloadIntervalOperation,     //读取低电状态下低电信息包上报间隔
    mk_ai_taskReadAutoPowerOnAfterChargingOperation,    //读取充电自动开机功能
    mk_ai_taskReadLowPowerLoRaVoltageThresholdOperation,   //读取LORA低电判定条件-电压值
    mk_ai_taskReadLowPowerLoRaMinSampleIntervalOperation,  //读取LORA低电判定条件-最小采样间隔
    mk_ai_taskReadLowPowerLoRaSampleTimesOperation,        //读取LORA低电判定条件-连续采样次数
    mk_ai_taskReadLowPowerGPSVoltageThresholdOperation,   //读取GPS低电判定条件-电压值
    mk_ai_taskReadLowPowerGPSMinSampleIntervalOperation,  //读取GPS低电判定条件-最小采样间隔
    mk_ai_taskReadLowPowerGPSSampleTimesOperation,        //读取GPS低电判定条件-连续采样次数
    
#pragma mark - 蓝牙参数
    mk_ai_taskReadConnectationNeedPasswordOperation,    //读取是否需要连接密码
    mk_ai_taskReadPasswordOperation,            //读取连接密码
    mk_ai_taskReadBroadcastTimeoutOperation,    //读取广播超时时长
    mk_ai_taskReadBeaconStatusOperation,        //读取Beacon模式开关
    mk_ai_taskReadAdvIntervalOperation,         //读取广播间隔
    mk_ai_taskReadTxPowerOperation,             //读取Tx Power
    mk_ai_taskReadDeviceNameOperation,          //读取广播名称
    
#pragma mark - 模式相关参数读取
    mk_ai_taskReadGpsFixStrategyOperation,            //读取数据GPS上报策略
    mk_ai_taskReadPeriodicModeReportIntervalOperation,              //读取定期模式上报间隔
    mk_ai_taskReadTimingModeReportingTimePointOperation,            //读取定时模式时间点
    mk_ai_taskReadMotionModeEventsNotifyEventOnStartOperation,      //读取运动模式-运动开始事件信息开关
    mk_ai_taskReadMotionModeEventsFixOnStartOperation,              //读取运动模式-运动开始定位开关
    mk_ai_taskReadMotionModeNumberOfFixOnStartOperation,            //读取运动开始定位上报次数
    mk_ai_taskReadMotionModeEventsNotifyEventInTripOperation,       //读取运动模式-运动中事件信息开关
    mk_ai_taskReadMotionModeEventsFixInTripOperation,               //读取运动模式-运动中定位开关
    mk_ai_taskReadMotionModeReportIntervalInTripOperation,          //读取运动中定位间隔
    mk_ai_taskReadMotionModeEventsNotifyEventOnEndOperation,      //读取运动模式-运动结束事件信息开关
    mk_ai_taskReadMotionModeEventsFixOnEndOperation,              //读取运动模式-运动结束定位开关
    mk_ai_taskReadMotionModeReportIntervalOnEndOperation,           //读取运动结束定位间隔
    mk_ai_taskReadMotionModeNumberOfFixOnEndOperation,              //读取运动结束定位次数
    mk_ai_taskReadMotionModeTripEndTimeoutOperation,                //读取运动结束判断时间
    mk_ai_taskReadMotionModeEventsFixOnStationaryStateOperation,    //读取运动模式-静止定位开关
    mk_ai_taskReadReportIntervalOnStationaryOperation,              //读取运动禁止状态上报间隔
    
    
#pragma mark - 扫描过滤参数
    mk_ai_taskReadScanningPHYTypeOperation,             //读取扫描PHY过滤
    mk_ai_taskReadRssiFilterValueOperation,             //读取RSSI过滤规则
    mk_ai_taskReadFilterRelationshipOperation,          //读取广播内容过滤逻辑
    mk_ai_taskReadFilterTypeStatusOperation,            //读取过滤设备类型开关
    mk_ai_taskReadFilterByMacPreciseMatchOperation, //读取精准过滤MAC开关
    mk_ai_taskReadFilterByMacReverseFilterOperation,    //读取反向过滤MAC开关
    mk_ai_taskReadFilterMACAddressListOperation,        //读取MAC过滤列表
    mk_ai_taskReadFilterByAdvNamePreciseMatchOperation, //读取精准过滤ADV Name开关
    mk_ai_taskReadFilterByAdvNameReverseFilterOperation,    //读取反向过滤ADV Name开关
    mk_ai_taskReadFilterAdvNameListOperation,           //读取ADV Name过滤列表
    mk_ai_taskReadFilterByBeaconStatusOperation,        //读取iBeacon类型过滤开关
    mk_ai_taskReadFilterByBeaconMajorRangeOperation,    //读取iBeacon类型Major范围
    mk_ai_taskReadFilterByBeaconMinorRangeOperation,    //读取iBeacon类型Minor范围
    mk_ai_taskReadFilterByBeaconUUIDOperation,          //读取iBeacon类型UUID
    mk_ai_taskReadFilterByUIDStatusOperation,                //读取UID类型过滤开关
    mk_ai_taskReadFilterByUIDNamespaceIDOperation,           //读取UID类型过滤的Namespace ID
    mk_ai_taskReadFilterByUIDInstanceIDOperation,            //读取UID类型过滤的Instance ID
    mk_ai_taskReadFilterByURLStatusOperation,               //读取URL类型过滤开关
    mk_ai_taskReadFilterByURLContentOperation,              //读取URL过滤的内容
    mk_ai_taskReadFilterByTLMStatusOperation,               //读取TLM过滤开关
    mk_ai_taskReadFilterByTLMVersionOperation,              //读取TLM过滤类型
    mk_ai_taskReadFilterByBXPBeaconStatusOperation,      //读取BXP-iBeacon类型过滤开关
    mk_ai_taskReadFilterByBXPBeaconMajorRangeOperation,    //读取BXP-iBeacon类型Major范围
    mk_ai_taskReadFilterByBXPBeaconMinorRangeOperation,    //读取BXP-iBeacon类型Minor范围
    mk_ai_taskReadFilterByBXPBeaconUUIDOperation,          //读取BXP-iBeacon类型UUID
    mk_ai_taskReadBXPAccFilterStatusOperation,          //读取BeaconX Pro-ACC设备过滤开关
    mk_ai_taskReadBXPTHFilterStatusOperation,           //读取BeaconX Pro-T&H设备过滤开关
    mk_ai_taskReadBXPDeviceInfoFilterStatusOperation,       //读取BXP-DeviceInfo过滤条件开关
    mk_ai_taskReadBXPButtonFilterStatusOperation,           //读取BXP-Button过滤条件开关
    mk_ai_taskReadBXPButtonAlarmFilterStatusOperation,      //读取BXP-Button报警过滤开关
    mk_ai_taskReadFilterByBXPTagIDStatusOperation,         //读取BXP-T&S TagID类型开关
    mk_ai_taskReadPreciseMatchTagIDStatusOperation,        //读取BXP-T&S TagID类型精准过滤tagID开关
    mk_ai_taskReadReverseFilterTagIDStatusOperation,    //读取读取BXP-T&S TagID类型反向过滤tagID开关
    mk_ai_taskReadFilterBXPTagIDListOperation,             //读取BXP-T&S TagID过滤规则
    mk_ai_taskReadFilterBXPTofStatusOperation,              //读取BXP-TOF设备过滤开关
    mk_ai_taskReadFilterBXPTofMfgCodeListOperation,         //读取BXP-TOF设备过滤MFG code
    mk_ai_taskReadFilterByPirStatusOperation,           //读取PIR过滤开关
    mk_ai_taskReadFilterByPirDetectionStatusOperation,  //读取PIR设备过滤sensor_detection_status
    mk_ai_taskReadFilterByPirSensorSensitivityOperation,    //读取PIR设备过滤sensor_sensitivity
    mk_ai_taskReadFilterByPirDoorStatusOperation,           //读取PIR设备过滤door_status
    mk_ai_taskReadFilterByPirDelayResponseStatusOperation,  //读取PIR设备过滤delay_response_status
    mk_ai_taskReadFilterByPirMajorRangeOperation,           //读取PIR设备Major过滤范围
    mk_ai_taskReadFilterByPirMinorRangeOperation,           //读取PIR设备Minor过滤范围
    mk_ai_taskReadFilterByNanoBeaconStatusOperation,        //读取NanoBeaconInfo类型过滤开关
    mk_ai_taskReadFilterByNanoBeaconAdvTypeOperation,       //读取NanoBeaconInfo类型过滤ADV TYPE
    mk_ai_taskReadFilterByNanoBeaconTriggerStatusOperation, //读取NanoBeaconInfo类型过滤Trigger Status
    mk_ai_taskReadFilterByOtherStatusOperation,         //读取Other过滤条件开关
    mk_ai_taskReadFilterByOtherRelationshipOperation,   //读取Other过滤条件的逻辑关系
    mk_ai_taskReadFilterByOtherConditionsOperation,     //读取Other的过滤条件列表
    
#pragma mark - 设备LoRa参数读取
    mk_ai_taskReadLorawanNetworkStatusOperation,    //读取LoRaWAN网络状态
    mk_ai_taskReadLorawanRegionOperation,           //读取LoRaWAN频段
    mk_ai_taskReadLorawanModemOperation,            //读取LoRaWAN入网类型
    mk_ai_taskReadLorawanDEVEUIOperation,           //读取LoRaWAN DEVEUI
    mk_ai_taskReadLorawanAPPEUIOperation,           //读取LoRaWAN APPEUI
    mk_ai_taskReadLorawanAPPKEYOperation,           //读取LoRaWAN APPKEY
    mk_ai_taskReadLorawanDEVADDROperation,          //读取LoRaWAN DEVADDR
    mk_ai_taskReadLorawanAPPSKEYOperation,          //读取LoRaWAN APPSKEY
    mk_ai_taskReadLorawanNWKSKEYOperation,          //读取LoRaWAN NWKSKEY
    mk_ai_taskReadLorawanClassTypeOperation,        //读取LoRaWAN ClassType
    mk_ai_taskReadLorawanADRACKLimitOperation,              //读取ADR_ACK_LIMIT
    mk_ai_taskReadLorawanADRACKDelayOperation,              //读取ADR_ACK_DELAY
    mk_ai_taskReadLorawanCHOperation,               //读取LoRaWAN CH
    mk_ai_taskReadLorawanDROperation,               //读取LoRaWAN DR
    mk_ai_taskReadLorawanUplinkStrategyOperation,   //读取LoRaWAN数据发送策略
    mk_ai_taskReadLorawanDutyCycleStatusOperation,  //读取dutycyle
    mk_ai_taskReadMulticaseGroupStatusOperation,            //读取组播开关
    mk_ai_taskReadMcAddrOperation,                          //读取组播地址
    mk_ai_taskReadMcAppSkeyOperation,                       //读取组播APPSKEY
    mk_ai_taskReadMcNwkSkeyOperation,                        //读取组播NWKSKEY
    mk_ai_taskReadLorawanDevTimeSyncIntervalOperation,  //读取同步时间同步间隔
    mk_ai_taskReadLorawanNetworkCheckIntervalOperation, //读取网络确认间隔
    mk_ai_taskReadDeviceInfoMessageTypeOperation,       //读取设备信息包上行配置
    mk_ai_taskReadHeartbeatMessageTypeOperation,        //读取心跳包上行配置
    mk_ai_taskReadLowPowerMessageTypeOperation,         //读取低电信息包上行配置
    mk_ai_taskReadEventMessageTypeOperation,            //读取事件信息包上行配置
    mk_ai_taskReadPositioningPayloadDataOperation,      //读取定位数据包上行配置
    mk_ai_taskReadGPSLimitPayloadDataOperation,         //读取极限定位数据包上行配置
    mk_ai_taskReadBeaconMessageTypeOperation,           //读取网关信息包上行配置
    mk_ai_taskReadAlarmMessageTypeOperation,            //读取报警信息包上行配置
    mk_ai_taskReadGatewayMessageTypeOperation,          //读取网关信息包上行配置
    
#pragma mark - 其他应用功能
    mk_ai_taskReadTHFunctionStatusOperation,                    //读取温湿度采样开关
    mk_ai_taskReadTHSampleRateOperation,                        //读取温湿度采样间隔
    
#pragma mark - 扫描参数
    mk_ai_taskReadScanReportStrategiesOperation,        //读取扫描上报策略
    mk_ai_taskReadDuplicateDataFilterOperation,         //读取重复数据过滤规则
    mk_ai_taskReadDataRetentionStrategyOperation,       //读取扫描数据保留策略
    mk_ai_taskReadReportDataMaxLengthOperation,         //读取扫描数据最大上报长度
    mk_ai_taskReadBXPUploadBroadcastOperation,          //读取BXP设备可单独上报广播报
    mk_ai_taskReadAlarmDuplicateDataFilterOperation,    //读取报警数据重复数据过滤规则
    mk_ai_taskReadAlarmDuplicateDataCycleOperation,     //读取报警数据重复数据判定周期
    mk_ai_taskReadAlarmSwitchStatusOperation,           //读取报警功能开关
    mk_ai_taskReadTimingScanImmediatelyReportDurationOperation,                 //读取定时扫描&立即上报扫描时长
    mk_ai_taskReadTimingScanImmediatelyReportTimePointOperation,                //读取定时扫描&立即上报定时扫描时间
    mk_ai_taskReadPeriodicScanImmediatelyReportParamsOperation,                 //读取定期扫描&立即上报扫描参数
    mk_ai_taskReadScanAlwaysOnPeriodicReportIntervalOperation,                  //读取扫描常开&定期上报上报间隔
    mk_ai_taskReadPeriodicScanPeriodicReportParamsOperation,                    //读取定期扫描定期上报扫描参数
    mk_ai_taskReadScanAlwaysOnTimingReportTimePointOperation,                   //读取扫描常开&定时上报定时上报时间
    mk_ai_taskReadTimingScanTimingReportDurationOperation,                      //读取定时扫描&定时上报扫描时长
    mk_ai_taskReadTimingScanTimingReportScanTimePointOperation,                 //读取定时扫描&定时上报定时扫描时间
    mk_ai_taskReadTimingScanTimingReportReportTimePointOperation,               //读取定时扫描&定时上报定时上报时间
    mk_ai_taskReadPeriodicScanTimingReportParamsOperation,                      //读取定期扫描&定时上报扫描参数
    mk_ai_taskReadPeriodicScanTimingReportReportTimePointOperation,             //读取定期扫描&定时上报定时上报时间
    mk_ai_taskReadBeaconContentOperation,               //读取iBeacon上报内容
    mk_ai_taskReadUIDContentOperation,                  //读取UID上报内容
    mk_ai_taskReadURLContentOperation,                  //读取URL上报内容
    mk_ai_taskReadTLMContentOperation,                  //读取TLM上报内容
    mk_ai_taskReadBXPACCContentOperation,               //读取BXP-ACC上报内容
    mk_ai_taskReadBXPTHContentOperation,                //读取BXP-T&H上报内容
    mk_ai_taskReadBXPDeviceInfoContentOperation,        //读取BXP-DeviceInfo上报内容
    mk_ai_taskReadBXPTagContentOperation,               //读取BXP-Tag上报内容
    mk_ai_taskReadBXPTofContentOperation,               //读取BXP-Tof上报内容
    mk_ai_taskReadBXPPirContentOperation,               //读取BXP-Pir上报内容
    mk_ai_taskReadBXPBeaconContentOperation,            //读取BXP-iBeacon上报内容
    mk_ai_taskReadBXPButtonContentOperation,            //读取BXP-Button上报内容
    mk_ai_taskReadNanoBeaconContentOperation,            //读取NanoBeacon上报内容
    mk_ai_taskReadOtherTypeContentOperation,            //读取Other Type Content
    mk_ai_taskReadOtherBlockOptionsOperation,           //读取Ohter Type Block Options
    
#pragma mark - 定位参数读取
    mk_ai_taskReadGpsExtremeModeOperation,              //读取GPS极限上传开关
    mk_ai_taskReadGPSFixPositioningTimeoutOperation,    //读取GPS定位超时时间
    mk_ai_taskReadGPSFixPDOPOperation,                  //读取GPS定位PDOP
    
#pragma mark - 系统参数配置
    mk_ai_taskPowerOffOperation,                //设备关机
    mk_ai_taskRestartDeviceOperation,           //设备重启
    mk_ai_taskFactoryResetOperation,            //恢复出厂设置
    mk_ai_taskConfigDeviceTimeOperation,        //配置时间
    mk_ai_taskConfigTimeZoneOperation,          //配置时区
    mk_ai_taskConfigHeartbeatIntervalOperation, //配置心跳间隔
    mk_ai_taskConfigIndicatorSettingsOperation,             //配置指示灯开关
    mk_ai_taskConfigMagnetTurnOnMethodOperation,            //配置磁铁开机方式选择
    mk_ai_taskConfigTurnOffDeviceByButtonStatusOperation,           //配置按键关机功能开关
    mk_ai_taskConfigShutDownPayloadStatusOperation,                 //配置关机信息包开关
    mk_ai_taskConfigThreeAxisWakeupConditionsOperation,         //配置三轴唤醒条件
    mk_ai_taskConfigThreeAxisMotionParametersOperation,         //配置运动检测判断
    mk_ai_taskConfigContinuityTransferFunctionStatusOperation,      //配置断电续传功能
    
#pragma mark - 电池管理
    mk_ai_taskBatteryResetOperation,                    //清除电池电量数据
    mk_ai_taskConfigLowPowerPromptOperation,            //配置低电百分比
    mk_ai_taskConfigLowPowerPayloadStatusOperation,     //配置低电触发心跳开关状态
    mk_ai_taskConfigLowPowerPayloadIntervalOperation,   //配置低电状态下低电信息包上报间隔
    mk_ai_taskConfigAutoPowerOnAfterChargingOperation,  //配置充电自动开机功能
    mk_ai_taskConfigLowPowerLoRaVoltageThresholdOperation,          //配置LoRa低电判断条件:低电电压值
    mk_ai_taskConfigLowPowerLoRaMinSampleIntervalOperation,         //配置LoRa低电判断条件:最小采样间隔
    mk_ai_taskConfigLowPowerLoRaSampleTimesOperation,               //配置LoRa低电判断条件:连续采样次数
    mk_ai_taskConfigLowPowerGPSVoltageThresholdOperation,          //配置GPS低电判断条件:低电电压值
    mk_ai_taskConfigLowPowerGPSMinSampleIntervalOperation,         //配置GPS低电判断条件:最小采样间隔
    mk_ai_taskConfigLowPowerGPSSampleTimesOperation,               //配置GPS低电判断条件:连续采样次数
    
#pragma mark - 蓝牙参数
    mk_ai_taskConfigNeedPasswordOperation,              //读取蓝牙密码开关
    mk_ai_taskConfigPasswordOperation,                  //读取蓝牙连接密码
    mk_ai_taskConfigBroadcastTimeoutOperation,          //读取广播超时时长
    mk_ai_taskConfigBeaconStatusOperation,              //配置Beacon模式开关
    mk_ai_taskConfigAdvIntervalOperation,               //读取广播间隔
    mk_ai_taskConfigTxPowerOperation,                   //读取Tx Power
    mk_ai_taskConfigDeviceNameOperation,                //读取广播名称
    
#pragma mark - 配置模式相关参数
    mk_ai_taskConfigGpsFixStrategyOperation,                  //GPS上报策略
    mk_ai_taskConfigPeriodicModeReportIntervalOperation,            //配置定期模式上报间隔
    mk_ai_taskConfigTimingModeReportingTimePointOperation,          //配置定时模式时间点
    mk_ai_taskConfigMotionModeEventsNotifyEventOnStartOperation,    //配置运动模式-运动开始事件信息开关
    mk_ai_taskConfigMotionModeEventsFixOnStartOperation,            //配置运动模式-运动开始定位开关
    mk_ai_taskConfigMotionModeNumberOfFixOnStartOperation,          //配置运动开始定位上报次数
    mk_ai_taskConfigMotionModeEventsNotifyEventInTripOperation,     //配置运动模式-运动中事件信息开关
    mk_ai_taskConfigMotionModeEventsFixInTripOperation,             //配置运动模式-运动中定位开关
    mk_ai_taskConfigMotionModeReportIntervalInTripOperation,        //配置运动中定位间隔
    mk_ai_taskConfigMotionModeEventsNotifyEventOnEndOperation,      //配置运动模式-运动结束事件信息开关
    mk_ai_taskConfigMotionModeEventsFixOnEndOperation,              //配置运动模式-运动结束定位开关
    mk_ai_taskConfigMotionModeReportIntervalOnEndOperation,         //配置运动结束定位间隔
    mk_ai_taskConfigMotionModeNumberOfFixOnEndOperation,            //配置运动结束定位次数
    mk_ai_taskConfigMotionModeTripEndTimeoutOperation,              //配置运动结束判断时间
    mk_ai_taskConfigMotionModeEventsFixOnStationaryStateOperation,  //配置运动模式-静止定位开关
    mk_ai_taskConfigReportIntervalOnStationaryOperation,            //配置运动禁止状态上报间隔
    
#pragma mark - 扫描过滤参数
    mk_ai_taskConfigScanningPHYTypeOperation,                   //配置扫描PHY过滤
    mk_ai_taskConfigRssiFilterValueOperation,           //配置rssi过滤规则
    mk_ai_taskConfigFilterRelationshipOperation,        //配置广播内容过滤逻辑
    mk_ai_taskConfigFilterByMacPreciseMatchOperation,   //配置精准过滤MAC开关
    mk_ai_taskConfigFilterByMacReverseFilterOperation,  //配置反向过滤MAC开关
    mk_ai_taskConfigFilterMACAddressListOperation,      //配置MAC过滤规则
    mk_ai_taskConfigFilterByAdvNamePreciseMatchOperation,   //配置精准过滤Adv Name开关
    mk_ai_taskConfigFilterByAdvNameReverseFilterOperation,  //配置反向过滤Adv Name开关
    mk_ai_taskConfigFilterAdvNameListOperation,             //配置Adv Name过滤规则
    mk_ai_taskConfigFilterByBeaconStatusOperation,          //配置iBeacon类型过滤开关
    mk_ai_taskConfigFilterByBeaconMajorOperation,           //配置iBeacon类型过滤的Major范围
    mk_ai_taskConfigFilterByBeaconMinorOperation,           //配置iBeacon类型过滤的Minor范围
    mk_ai_taskConfigFilterByBeaconUUIDOperation,            //配置iBeacon类型过滤的UUID
    mk_ai_taskConfigFilterByUIDStatusOperation,                 //配置UID类型过滤的开关状态
    mk_ai_taskConfigFilterByUIDNamespaceIDOperation,            //配置UID类型过滤的Namespace ID
    mk_ai_taskConfigFilterByUIDInstanceIDOperation,             //配置UID类型过滤的Instance ID
    mk_ai_taskConfigFilterByURLStatusOperation,                 //配置URL类型过滤的开关状态
    mk_ai_taskConfigFilterByURLContentOperation,                //配置URL类型过滤的内容
    mk_ai_taskConfigFilterByTLMStatusOperation,                 //配置TLM过滤开关
    mk_ai_taskConfigFilterByTLMVersionOperation,                //配置TLM过滤数据类型
    mk_ai_taskConfigFilterByBXPBeaconStatusOperation,          //配置BXP-iBeacon类型过滤开关
    mk_ai_taskConfigFilterByBXPBeaconMajorOperation,           //配置BXP-iBeacon类型过滤的Major范围
    mk_ai_taskConfigFilterByBXPBeaconMinorOperation,           //配置BXP-iBeacon类型过滤的Minor范围
    mk_ai_taskConfigFilterByBXPBeaconUUIDOperation,            //配置BXP-iBeacon类型过滤的UUID
    mk_ai_taskConfigBXPAccFilterStatusOperation,            //配置BeaconX Pro-ACC设备过滤开关
    mk_ai_taskConfigBXPTHFilterStatusOperation,             //配置BeaconX Pro-TH设备过滤开关
    mk_ai_taskConfigFilterByBXPDeviceInfoStatusOperation,       //配置BXP-DeviceInfo过滤开关
    mk_ai_taskConfigFilterByBXPButtonStatusOperation,           //配置BXP-Button过滤开关
    mk_ai_taskConfigFilterByBXPButtonAlarmStatusOperation,      //配置BXP-Button类型过滤内容
    mk_ai_taskConfigFilterByBXPTagIDStatusOperation,            //配置BXP-T&S TagID类型过滤开关
    mk_ai_taskConfigPreciseMatchTagIDStatusOperation,           //配置BXP-T&S TagID类型精准过滤Tag-ID开关
    mk_ai_taskConfigReverseFilterTagIDStatusOperation,          //配置BXP-T&S TagID类型反向过滤Tag-ID开关
    mk_ai_taskConfigFilterBXPTagIDListOperation,                //配置BXP-T&S TagID过滤规则
    mk_ai_taskConfigFilterByTofStatusOperation,                 //配置BXP-TOF设备过滤开关
    mk_ai_taskConfigFilterBXPTofListOperation,                  //配置BXP-TOF设备过滤开关
    mk_ai_taskConfigFilterByPirStatusOperation,             //配置PIR设备过滤开关
    mk_ai_taskConfigFilterByPirDetectionStatusOperation,    //配置PIR设备过滤sensor_detection_status
    mk_ai_taskConfigFilterByPirSensorSensitivityOperation,  //配置PIR设备过滤sensor_sensitivity
    mk_ai_taskConfigFilterByPirDoorStatusOperation,         //配置PIR设备过滤door_status
    mk_ai_taskConfigFilterByPirDelayResponseStatusOperation,    //配置PIR设备过滤delay_response_status
    mk_ai_taskConfigFilterByPirMajorOperation,                  //配置PIR设备Major过滤范围
    mk_ai_taskConfigFilterByPirMinorOperation,                  //配置PIR设备Minor过滤范围
    mk_ai_taskConfigFilterByNanoBeaconStatusOperation,          //配置NanoBeaconInfo类型过滤开关
    mk_ai_taskConfigFilterByNanoBeaconAdvTypeOperation,         //配置NanoBeaconInfo类型过滤ADV TYPE
    mk_ai_taskConfigFilterByNanoBeaconTriggerStatusOperation,   //配置NanoBeaconInfo类型过滤Trigger Status
    mk_ai_taskConfigFilterByOtherStatusOperation,           //配置Other过滤关系开关
    mk_ai_taskConfigFilterByOtherRelationshipOperation,     //配置Other过滤条件逻辑关系
    mk_ai_taskConfigFilterByOtherConditionsOperation,       //配置Other过滤条件列表
    
#pragma mark - 设备LoRa参数配置
    mk_ai_taskConfigRegionOperation,                    //配置LoRaWAN的region
    mk_ai_taskConfigModemOperation,                     //配置LoRaWAN的入网类型
    mk_ai_taskConfigDEVEUIOperation,                    //配置LoRaWAN的devEUI
    mk_ai_taskConfigAPPEUIOperation,                    //配置LoRaWAN的appEUI
    mk_ai_taskConfigAPPKEYOperation,                    //配置LoRaWAN的appKey
    mk_ai_taskConfigDEVADDROperation,                   //配置LoRaWAN的DevAddr
    mk_ai_taskConfigAPPSKEYOperation,                   //配置LoRaWAN的APPSKEY
    mk_ai_taskConfigNWKSKEYOperation,                   //配置LoRaWAN的NwkSKey
    mk_ai_taskConfigClassTypeOperation,                 //配置LoRaWAN ClassType
    mk_ai_taskConfigLorawanADRACKLimitOperation,        //配置ADR_ACK_LIMIT
    mk_ai_taskConfigLorawanADRACKDelayOperation,        //配置ADR_ACK_DELAY
    mk_ai_taskConfigCHValueOperation,                   //配置LoRaWAN的CH值
    mk_ai_taskConfigDRValueOperation,                   //配置LoRaWAN的DR值
    mk_ai_taskConfigUplinkStrategyOperation,            //配置LoRaWAN数据发送策略
    mk_ai_taskConfigDutyCycleStatusOperation,           //配置LoRaWAN的duty cycle
    mk_ai_taskConfigMulticaseGroupStatusOperation,      //配置组播开关
    mk_ai_taskConfigMcADDROperation,                    //配置组播地址
    mk_ai_taskConfigMcAPPSKEYOperation,                 //配置组播APPSKEY
    mk_ai_taskConfigMcNWKSKEYOperation,                 //配置组播NWKSKEY
    mk_ai_taskConfigTimeSyncIntervalOperation,          //配置LoRaWAN的同步指令间隔
    mk_ai_taskConfigNetworkCheckIntervalOperation,      //配置LoRaWAN的LinkCheckReq间隔
    mk_ai_taskConfigDeviceInfoPayloadTypeOperation,     //配置设备信息包上行参数
    mk_ai_taskConfigHeartbeatPayloadTypeOperation,      //配置心跳包上行参数
    mk_ai_taskConfigLowPowerPayloadTypeOperation,       //配置低电信息包上行配置
    mk_ai_taskConfigEventPayloadTypeOperation,          //配置事件信息包上行参数
    mk_ai_taskConfigPositioningPayloadTypeOperation,    //配置定位数据包上行配置
    mk_ai_taskConfigGPSLimitPayloadTypeOperation,       //配置极限定位数据包上行配置
    mk_ai_taskConfigBeaconPayloadTypeOperation,         //配置Beacon信息包上行参数
    mk_ai_taskConfigAlarmPayloadTypeOperation,          //配置报警信息包上行配置
    mk_ai_taskConfigGatewayPayloadTypeOperation,        //配置网关信息包上行配置
    
#pragma mark - 其他应用参数
    mk_ai_taskConfigTHFunctionStatusOperation,              //读取温湿度采样开关
    mk_ai_taskConfigTHSampleRateOperation,                  //读取温湿度采样频率
    
#pragma mark - 扫描参数
    mk_ai_taskConfigScanReportStrategyOperation,        //配置扫描上报策略
    mk_ai_taskConfigDuplicateDataFilterOperation,               //配置重复数据过滤规则
    mk_ai_taskConfigDataRetentionStrategyOperation,     //配置扫描数据保留策略
    mk_ai_taskConfigReportDataMaxLengthOperation,       //配置扫描数据最大上报长度
    mk_ai_taskConfigBXPUploadBroadcastStatusOperation,  //配置BXP设备可单独上报广播包
    mk_ai_taskConfigAlarmDuplicateDataFilterOperation,  //配置报警数据重复数据过滤规则
    mk_ai_taskConfigAlarmDuplicateDataCycleOperation,   //配置报警数据重复数据判定周期
    mk_ai_taskConfigAlarmSwitchStatusOperation,         //配置报警功能开关
    mk_ai_taskConfigTimingScanImmediatelyReportDurationOperation,           //配置定时扫描&立即上报扫描时长
    mk_ai_taskConfigTimingScanImmediatelyReportTimePointOperation,          //配置定时扫描&立即上报定时扫描时间
    mk_ai_taskConfigPeriodicScanImmediatelyReportParamsOperation,           //配置定期扫描&立即上报参数
    mk_ai_taskConfigScanAlwaysOnPeriodicReportIntervalOperation,           //配置扫描常开&定期上报上报间隔
    mk_ai_taskConfigPeriodicScanPeriodicReportParamsOperation,              //配置定期扫描定期上报扫描参数
    mk_ai_taskConfigScanAlwaysOnTimingReportTimePointOperation,             //配置扫描常开&定时上报定时上报时间
    mk_ai_taskConfigTimingScanTimingReportDurationOperation,                //配置定时扫描&定时上报扫描时长
    mk_ai_taskConfigTimingScanTimingReportScanTimePointOperation,           //配置定时扫描&定时上报定时扫描时间
    mk_ai_taskConfigTimingScanTimingReportReportTimePointOperation,         //配置定时扫描&定时上报定时上报时间
    mk_ai_taskConfigPeriodicScanTimingReportParamsOperation,                //配置定期扫描&定时上报扫描参数
    mk_ai_taskConfigPeriodicScanTimingReportReportTimePointOperation,       //配置定期扫描&定时上报定时上报时间
    mk_ai_taskConfigBeaconContentOperation,             //配置iBeacon上报内容
    mk_ai_taskConfigUIDContentOperation,                //配置UID上报内容
    mk_ai_taskConfigURLContentOperation,                //配置URL上报内容
    mk_ai_taskConfigTLMContentOperation,                //配置TLM上报内容
    mk_ai_taskConfigBXPACCContentOperation,             //配置BXP-ACC
    mk_ai_taskConfigBXPTHContentOperation,              //配置BXP-TH
    mk_ai_taskConfigBXPDeviceInfoContentOperation,      //配置BXP-Device Info
    mk_ai_taskConfigBXPTagContentOperation,             //配置BXP-Tag
    mk_ai_taskConfigBXPTofContentOperation,             //配置BXP-Tof
    mk_ai_taskConfigBXPPirContentOperation,             //配置BXP-Pir
    mk_ai_taskConfigBXPBeaconContentOperation,          //配置BXP-iBeacon
    mk_ai_taskConfigBXPButtonContentOperation,          //配置BXP-Button
    mk_ai_taskConfigNanoBeaconContentOperation,         //配置NanoBeacon
    mk_ai_taskConfigOtherTypeContentOperation,          //配置Other Type Content
    mk_ai_taskConfigOtherBlockOptionsOperation,         //配置Other Block Data
#pragma mark - 定位参数配置
    mk_ai_taskConfigGPSExtremeModeOperation,                //配置GPS极限上传开关
    mk_ai_taskConfigGPSFixPositioningTimeoutOperation,      //配置GPS定位超时时间
    mk_ai_taskConfigGPSFixPDOPOperation,                    //配置GPS定位PDOP
    
#pragma mark - 存储数据协议
    mk_ai_taskReadNumberOfDaysStoredDataOperation,      //读取多少天本地存储的数据
    mk_ai_taskClearAllDatasOperation,                   //清除存储的所有数据
    mk_ai_taskPauseSendLocalDataOperation,              //暂停/恢复数据传输
};

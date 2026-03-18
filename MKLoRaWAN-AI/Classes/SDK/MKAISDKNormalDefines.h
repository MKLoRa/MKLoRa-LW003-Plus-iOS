#pragma mark ****************************************Enumerate************************************************

#pragma mark - MKAICentralManager

typedef NS_ENUM(NSInteger, mk_ai_centralConnectStatus) {
    mk_ai_centralConnectStatusUnknow,                                           //未知状态
    mk_ai_centralConnectStatusConnecting,                                       //正在连接
    mk_ai_centralConnectStatusConnected,                                        //连接成功
    mk_ai_centralConnectStatusConnectedFailed,                                  //连接失败
    mk_ai_centralConnectStatusDisconnect,
};

typedef NS_ENUM(NSInteger, mk_ai_centralManagerStatus) {
    mk_ai_centralManagerStatusUnable,                           //不可用
    mk_ai_centralManagerStatusEnable,                           //可用状态
};

typedef NS_ENUM(NSInteger, mk_ai_gpsFixStrategy) {
    mk_ai_gpsFixStrategy_noReport,         //No Report
    mk_ai_gpsFixStrategy_periodic,        //Periodic Report
    mk_ai_gpsFixStrategy_timing,          //Timing Report
    mk_ai_gpsFixStrategy_motion,          //Motion Report
    mk_ai_gpsFixStrategy_reportWithBlePayload,   //Report With Ble Payload
};

typedef NS_ENUM(NSInteger, mk_ai_lowPowerPrompt) {
    mk_ai_lowPowerPrompt_tenPercent,
    mk_ai_lowPowerPrompt_twentyPercent,
    mk_ai_lowPowerPrompt_thirtyPercent,
    mk_ai_lowPowerPrompt_fortyPercent,
    mk_ai_lowPowerPrompt_FiftyPercent,
};

typedef NS_ENUM(NSInteger, mk_ai_detectionStatus) {
    mk_ai_detectionStatus_noMotionDetected,
    mk_ai_detectionStatus_motionDetected,
    mk_ai_detectionStatus_all
};

typedef NS_ENUM(NSInteger, mk_ai_sensorSensitivity) {
    mk_ai_sensorSensitivity_low,
    mk_ai_sensorSensitivity_medium,
    mk_ai_sensorSensitivity_high,
    mk_ai_sensorSensitivity_all
};

typedef NS_ENUM(NSInteger, mk_ai_doorStatus) {
    mk_ai_doorStatus_close,
    mk_ai_doorStatus_open,
    mk_ai_doorStatus_all
};

typedef NS_ENUM(NSInteger, mk_ai_delayResponseStatus) {
    mk_ai_delayResponseStatus_low,
    mk_ai_delayResponseStatus_medium,
    mk_ai_delayResponseStatus_high,
    mk_ai_delayResponseStatus_all
};

typedef NS_ENUM(NSInteger, mk_ai_loraWanRegion) {
    mk_ai_loraWanRegionAS923,
    mk_ai_loraWanRegionAU915,
    mk_ai_loraWanRegionEU868,
    mk_ai_loraWanRegionKR920,
    mk_ai_loraWanRegionIN865,
    mk_ai_loraWanRegionUS915,
    mk_ai_loraWanRegionRU864,
    mk_ai_loraWanRegionAS923_1,
    mk_ai_loraWanRegionAS923_2,
    mk_ai_loraWanRegionAS923_3,
    mk_ai_loraWanRegionAS923_4,
};

typedef NS_ENUM(NSInteger, mk_ai_loraWanModem) {
    mk_ai_loraWanModemABP,
    mk_ai_loraWanModemOTAA,
};

typedef NS_ENUM(NSInteger, mk_ai_loraWanClassType) {
    mk_ai_loraWanClassTypeA,          //Class A.
    mk_ai_loraWanClassTypeC,            //Class C.
};

typedef NS_ENUM(NSInteger, mk_ai_messageType) {
    mk_ai_messageTypeUnconfirmed,          //Unconfirmed.
    mk_ai_messageTypeConfirmed,            //Confirmed.
};

typedef NS_ENUM(NSInteger, mk_ai_dataRetentionStrategy) {
    mk_ai_dataRetentionStrategy_currentCyclePriority,          //Current Cycle Priority.
    mk_ai_dataRetentionStrategy_nextCyclePriority,            //Next Cycle Priority.
};

typedef NS_ENUM(NSInteger, mk_ai_reportDataMaxLengthType) {
    mk_ai_reportDataMaxLengthType_level1,          //Level 1(115 Bytes).
    mk_ai_reportDataMaxLengthType_level2,            //Level 2(242 Bytes).
};

typedef NS_ENUM(NSInteger, mk_ai_scanReportStrategy) {
    mk_ai_scanReportStrategy_close,                               //No Scan & No Report
    mk_ai_scanReportStrategy_timingScanImmediatelyReport,         //Timing Scan & Immediately Report
    mk_ai_scanReportStrategy_periodicScanImmediatelyReport,       //Periodic Scan & Immediately Report
    mk_ai_scanReportStrategy_scanAlwaysOnPeriodicReport,          //Scan Always On & Periodic Report
    mk_ai_scanReportStrategy_periodicScanPeriodicReport,          //Periodic Scan & Periodic Report
    mk_ai_scanReportStrategy_scanAlwaysOnTimingReport,            //Scan Always On & Timing Report
    mk_ai_scanReportStrategy_timingScanTimingReport,              //Timing Scan & Timing Report
    mk_ai_scanReportStrategy_periodicScanTimingReport,            //Periodic Scan & Timing Report
};

typedef NS_ENUM(NSInteger, mk_ai_filterByOther) {
    mk_ai_filterByOther_A,                 //Filter by A condition.
    mk_ai_filterByOther_AB,                //Filter by A & B condition.
    mk_ai_filterByOther_AOrB,              //Filter by A | B condition.
    mk_ai_filterByOther_ABC,               //Filter by A & B & C condition.
    mk_ai_filterByOther_ABOrC,             //Filter by (A & B) | C condition.
    mk_ai_filterByOther_AOrBOrC,           //Filter by A | B | C condition.
};

typedef NS_ENUM(NSInteger, mk_ai_magnetTurnOnMethod) {
    mk_ai_magnetTurnOnMethod_multipleApproaches,                           //Multiple approaches
    mk_ai_magnetTurnOnMethod_continuousApproach,                           //Continuous approach
};

typedef NS_ENUM(NSInteger, mk_ai_txPower) {
    mk_ai_txPowerNeg40dBm,   //RadioTxPower:-40dBm
    mk_ai_txPowerNeg20dBm,   //-20dBm
    mk_ai_txPowerNeg16dBm,   //-16dBm
    mk_ai_txPowerNeg12dBm,   //-12dBm
    mk_ai_txPowerNeg8dBm,    //-8dBm
    mk_ai_txPowerNeg4dBm,    //-4dBm
    mk_ai_txPower0dBm,       //0dBm
    mk_ai_txPower2dBm,       //2dBm
    mk_ai_txPower3dBm,       //3dBm
    mk_ai_txPower4dBm,       //4dBm
    mk_ai_txPower5dBm,       //5dBm
    mk_ai_txPower6dBm,       //6dBm
    mk_ai_txPower7dBm,       //7dBm
    mk_ai_txPower8dBm,       //8dBm
};

typedef NS_ENUM(NSInteger, mk_ai_duplicateDataFilter) {
    mk_ai_duplicateDataFilter_none,             //None
    mk_ai_duplicateDataFilter_mac,              //MAC
    mk_ai_duplicateDataFilter_macAndDataType,   //MAC+Data Type
    mk_ai_duplicateDataFilter_macAndRawData,    //MAC+Raw Data
};

typedef NS_ENUM(NSInteger, mk_ai_PHYMode) {
    mk_ai_PHYMode_BLE4,                     //1M PHY (BLE 4.x)
    mk_ai_PHYMode_BLE5,                     //1M PHY (BLE 5)
    mk_ai_PHYMode_BLE4AndBLE5,              //1M PHY (BLE 4.x + BLE 5)
    mk_ai_PHYMode_CodedBLE5,                //Coded PHY(BLE 5)
};

typedef NS_ENUM(NSInteger, mk_ai_filterRelationship) {
    mk_ai_filterRelationship_null,
    mk_ai_filterRelationship_mac,
    mk_ai_filterRelationship_advName,
    mk_ai_filterRelationship_rawData,
    mk_ai_filterRelationship_advNameAndRawData,
    mk_ai_filterRelationship_macAndadvNameAndRawData,
    mk_ai_filterRelationship_advNameOrRawData,
};

typedef NS_ENUM(NSInteger, mk_ai_filterByTLMVersion) {
    mk_ai_filterByTLMVersion_null,             //Do not filter data.
    mk_ai_filterByTLMVersion_0,                //Unencrypted TLM data.
    mk_ai_filterByTLMVersion_1,                //Encrypted TLM data.
};

typedef NS_ENUM(NSInteger, mk_ai_nanoBeaconAdvType) {
    mk_ai_nanoBeaconAdvType_all,
    mk_ai_nanoBeaconAdvType_norma,
    mk_ai_nanoBeaconAdvType_trigger,
};

typedef NS_ENUM(NSInteger, mk_ai_nanoBeaconTriggerStatus) {
    mk_ai_nanoBeaconTriggerStatus_all,
    mk_ai_nanoBeaconTriggerStatus_no,
    mk_ai_nanoBeaconTriggerStatus_cutOff,
    mk_ai_nanoBeaconTriggerStatus_button,
    mk_ai_nanoBeaconTriggerStatus_btnAndCutOff
};

@protocol mk_ai_scanTimePointProtocol <NSObject>

/// 0~23
@property (nonatomic, assign)NSInteger hour;

/// 0:00   1:10   2:20   3:30  4:40  5:50
@property (nonatomic, assign)NSInteger minuteGear;

@end

@protocol mk_ai_timingModeReportingTimePointProtocol <NSObject>

/// 0~23
@property (nonatomic, assign)NSInteger hour;

/// 0-59
@property (nonatomic, assign)NSInteger minuteGear;

@end

@protocol mk_ai_indicatorSettingsProtocol <NSObject>

@property (nonatomic, assign)BOOL lowPower;

@property (nonatomic, assign)BOOL charging;

@property (nonatomic, assign)BOOL fullCharged;

@property (nonatomic, assign)BOOL broadcast;

@property (nonatomic, assign)BOOL inFix;

@property (nonatomic, assign)BOOL fixSuccess;

@property (nonatomic, assign)BOOL fixFailed;

@end

@protocol mk_ai_motionModeEventsProtocol <NSObject>

@property (nonatomic, assign)BOOL notifyEventOnStart;

@property (nonatomic, assign)BOOL fixOnStart;

@property (nonatomic, assign)BOOL notifyEventInTrip;

@property (nonatomic, assign)BOOL fixInTrip;

@property (nonatomic, assign)BOOL notifyEventOnEnd;

@property (nonatomic, assign)BOOL fixOnEnd;

@end

@protocol mk_ai_BLEFilterRawDataProtocol <NSObject>

/// The currently filtered data type, refer to the definition of different Bluetooth data types by the International Bluetooth Organization, 1 byte of hexadecimal data
@property (nonatomic, copy)NSString *dataType;

/// Data location to start filtering.
@property (nonatomic, assign)NSInteger minIndex;

/// Data location to end filtering.
@property (nonatomic, assign)NSInteger maxIndex;

/// The currently filtered content. If minIndex==0,maxIndex must be 0.The data length should be maxIndex-minIndex, if maxIndex=0&&minIndex==0, the item length is not checked whether it meets the requirements.MAX length:29 Bytes
@property (nonatomic, copy)NSString *rawData;

@end

#pragma mark - ***********************Content Protocol************************

@protocol mk_ai_baseContentProtocol <NSObject>

/// YES:Report.     NO:Not Reported.
@property (nonatomic, assign)BOOL macAddress;

@property (nonatomic, assign)BOOL rssi;

@property (nonatomic, assign)BOOL timestamp;


@property (nonatomic, assign)BOOL advertising;

@property (nonatomic, assign)BOOL response;

@end



@protocol mk_ai_beaconContentProtocol <mk_ai_baseContentProtocol>

@property (nonatomic, assign)BOOL uuid;

@property (nonatomic, assign)BOOL major;

@property (nonatomic, assign)BOOL minor;

/// Measured RSSI@1M
@property (nonatomic, assign)BOOL measured;

@end


@protocol mk_ai_uidContentProtocol <mk_ai_baseContentProtocol>

/// RSSI@0M
@property (nonatomic, assign)BOOL measured;

@property (nonatomic, assign)BOOL namespaceID;

@property (nonatomic, assign)BOOL instanceID;

@end

@protocol mk_ai_urlContentProtocol <mk_ai_baseContentProtocol>

/// RSSI@0M
@property (nonatomic, assign)BOOL measured;

@property (nonatomic, assign)BOOL url;

@end

@protocol mk_ai_tlmContentProtocol <mk_ai_baseContentProtocol>

@property (nonatomic, assign)BOOL version;

@property (nonatomic, assign)BOOL battery;

@property (nonatomic, assign)BOOL temperature;

@property (nonatomic, assign)BOOL ADV_CNT;

@property (nonatomic, assign)BOOL SEC_CNT;

@end


@protocol mk_ai_bxpBeaconContentProtocol <mk_ai_beaconContentProtocol>

@property (nonatomic, assign)BOOL txPower;

@property (nonatomic, assign)BOOL advInterval;

@end


@protocol mk_ai_bxpDeviceInfoContentProtocol <mk_ai_baseContentProtocol>

@property (nonatomic, assign)BOOL txPower;

@property (nonatomic, assign)BOOL rangingData;

@property (nonatomic, assign)BOOL advInterval;

@property (nonatomic, assign)BOOL battery;

@property (nonatomic, assign)BOOL deviceProperty;

@property (nonatomic, assign)BOOL switchStatus;

@property (nonatomic, assign)BOOL firmwareVersion;

@property (nonatomic, assign)BOOL deviceName;

@end


@protocol mk_ai_bxpACCContentProtocol <mk_ai_baseContentProtocol>

@property (nonatomic, assign)BOOL txPower;

@property (nonatomic, assign)BOOL rangingData;

@property (nonatomic, assign)BOOL advInterval;

@property (nonatomic, assign)BOOL sampleRate;

@property (nonatomic, assign)BOOL fullScale;

@property (nonatomic, assign)BOOL motionThreshold;

@property (nonatomic, assign)BOOL axisData;

@property (nonatomic, assign)BOOL battery;

@end



@protocol mk_ai_bxpTHContentProtocol <mk_ai_baseContentProtocol>

@property (nonatomic, assign)BOOL txPower;

@property (nonatomic, assign)BOOL rangingData;

@property (nonatomic, assign)BOOL advInterval;

@property (nonatomic, assign)BOOL temperature;

@property (nonatomic, assign)BOOL humidity;

@property (nonatomic, assign)BOOL battery;

@end



@protocol mk_ai_bxpButtonContentProtocol <mk_ai_baseContentProtocol>

@property (nonatomic, assign)BOOL frameType;

@property (nonatomic, assign)BOOL statusFlag;

@property (nonatomic, assign)BOOL triggerCount;

@property (nonatomic, assign)BOOL deviceID;

@property (nonatomic, assign)BOOL firmwareType;

@property (nonatomic, assign)BOOL deviceName;

@property (nonatomic, assign)BOOL fullScale;

@property (nonatomic, assign)BOOL motionThreshold;

@property (nonatomic, assign)BOOL axisData;

@property (nonatomic, assign)BOOL temperature;

@property (nonatomic, assign)BOOL rangingData;

@property (nonatomic, assign)BOOL battery;

@property (nonatomic, assign)BOOL txPower;

@end


@protocol mk_ai_nanoBeaconProtocol <mk_ai_baseContentProtocol>

@property (nonatomic, assign)BOOL mfgID;

@property (nonatomic, assign)BOOL advType;

@property (nonatomic, assign)BOOL voltage;

@property (nonatomic, assign)BOOL temperature;

@property (nonatomic, assign)BOOL secCnt;

@property (nonatomic, assign)BOOL triggerStatus;

@end


@protocol mk_ai_bxpTagContentProtocol <mk_ai_baseContentProtocol>

@property (nonatomic, assign)BOOL sensorStatus;

@property (nonatomic, assign)BOOL hallCount;

@property (nonatomic, assign)BOOL motionCount;

@property (nonatomic, assign)BOOL axisData;

@property (nonatomic, assign)BOOL temperature;

@property (nonatomic, assign)BOOL humidity;

@property (nonatomic, assign)BOOL battery;

@property (nonatomic, assign)BOOL tagID;

@property (nonatomic, assign)BOOL deviceName;

@end

@protocol mk_ai_bxpTofContentProtocol <mk_ai_baseContentProtocol>

@property (nonatomic, assign)BOOL mfg;

@property (nonatomic, assign)BOOL beacon;

@property (nonatomic, assign)BOOL battery;

@property (nonatomic, assign)BOOL ranging;

@property (nonatomic, assign)BOOL user;

@property (nonatomic, assign)BOOL subType;

@property (nonatomic, assign)BOOL deviceName;

@end

@protocol mk_ai_bxpPirContentProtocol <mk_ai_baseContentProtocol>

@property (nonatomic, assign)BOOL pirDelayResponse;

@property (nonatomic, assign)BOOL doorStatus;

@property (nonatomic, assign)BOOL sensorSensitivity;

@property (nonatomic, assign)BOOL sensorDetection;

@property (nonatomic, assign)BOOL battery;

@property (nonatomic, assign)BOOL major;

@property (nonatomic, assign)BOOL minor;

@property (nonatomic, assign)BOOL rssi1m;

@property (nonatomic, assign)BOOL deviceName;

@end


@protocol mk_ai_otherTypeBlockDataProtocol <NSObject>

/// The currently filtered data type, refer to the definition of different Bluetooth data types by the International Bluetooth Organization, 1 byte of hexadecimal data
@property (nonatomic, copy)NSString *dataType;

/// Data location to start filtering.1~29.
@property (nonatomic, assign)NSInteger minIndex;

/// Data location to end filtering.minIndex~29.
@property (nonatomic, assign)NSInteger maxIndex;

@end

#pragma mark ****************************************Delegate************************************************

@protocol mk_ai_centralManagerScanDelegate <NSObject>

/// Scan to new device.
/// @param deviceModel device
/*
 @{
 @"rssi":@(-40),
 @"peripheral":peripheral,
 @"deviceName":(advDic[CBAdvertisementDataLocalNameKey] ? advDic[CBAdvertisementDataLocalNameKey] : @""),
 @"deviceType":@"00",
 @"txPower":txPower,
 @"battery":@"100",
 @"voltage":@"3.333V",
 @"needPassword":@(YES),
 @"temperature":@"10.05",
 @"humidity":@"-10.22",
 @"macAddress":@"AA:BB:CC:DD:EE:FF",
 @"connectable":advDic[CBAdvertisementDataIsConnectable],
 }
 */
- (void)mk_ai_receiveDevice:(NSDictionary *)deviceModel;

@optional

/// Starts scanning equipment.
- (void)mk_ai_startScan;

/// Stops scanning equipment.
- (void)mk_ai_stopScan;

@end

@protocol mk_ai_storageDataDelegate <NSObject>

- (void)mk_ai_receiveStorageData:(NSString *)content;

@end


@protocol mk_ai_centralManagerLogDelegate <NSObject>

- (void)mk_ai_receiveLog:(NSString *)deviceLog;

@end

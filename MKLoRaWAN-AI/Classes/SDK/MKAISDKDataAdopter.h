//
//  MKAISDKDataAdopter.h
//  MKLoRaWAN-AI_Example
//
//  Created by aa on 2022/10/19.
//  Copyright © 2022 aadyx2007@163.com. All rights reserved.
//

#import <Foundation/Foundation.h>

#import "MKAISDKNormalDefines.h"

NS_ASSUME_NONNULL_BEGIN

@interface MKAISDKDataAdopter : NSObject

+ (NSString *)fetchLowPowerPromptString:(mk_ai_lowPowerPrompt)prompt;

+ (NSString *)lorawanRegionString:(mk_ai_loraWanRegion)region;

+ (NSString *)fetchTxPower:(mk_ai_txPower)txPower;

+ (NSArray <NSDictionary *>*)parseTimingModeReportingTimePoint:(NSString *)content;

+ (NSString *)fetchTimingModeReportingTimePoint:(NSArray <mk_ai_timingModeReportingTimePointProtocol>*)dataList;

/// 实际值转换为0dBm、4dBm等
/// @param content content
+ (NSString *)fetchTxPowerValueString:(NSString *)content;

+ (NSString *)fetchMessageTypeString:(mk_ai_messageType)messageType;

+ (NSString *)fetchDataRetentionStrategyString:(mk_ai_dataRetentionStrategy)strategy;

+ (NSString *)fetchReportDataMaxLengthString:(mk_ai_reportDataMaxLengthType)level;

+ (NSString *)fetchScanReportStrategyString:(mk_ai_scanReportStrategy)strategy;

+ (NSArray <NSDictionary *>*)parseScanTimePoint:(NSString *)content;

+ (NSString *)fetchScanTimePoint:(NSArray <mk_ai_scanTimePointProtocol>*)dataList;

+ (NSString *)fetchDuplicateDataFilter:(mk_ai_duplicateDataFilter)filter;

+ (NSString *)fetchPHYTypeString:(mk_ai_PHYMode)mode;

+ (NSArray <NSString *>*)parseFilterMacList:(NSString *)content;

+ (NSArray <NSString *>*)parseFilterAdvNameList:(NSArray <NSData *>*)contentList;

+ (NSString *)parseOtherRelationship:(NSString *)other;

+ (NSArray *)parseOtherFilterConditionList:(NSString *)content;

+ (NSString *)parseOtherRelationshipToCmd:(mk_ai_filterByOther)relationship;

+ (BOOL)isConfirmRawFilterProtocol:(id <mk_ai_BLEFilterRawDataProtocol>)protocol;

+ (NSString *)fetchBeaconContentString:(id <mk_ai_beaconContentProtocol>)protocol;

+ (NSString *)fetchUIDContentString:(id <mk_ai_uidContentProtocol>)protocol;

+ (NSString *)fetchURLContentString:(id <mk_ai_urlContentProtocol>)protocol;

+ (NSString *)fetchTLMContentString:(id <mk_ai_tlmContentProtocol>)protocol;

+ (NSString *)fetchBXPBeaconContentString:(id <mk_ai_bxpBeaconContentProtocol>)protocol;

+ (NSString *)fetchBXPDeviceInfoContentString:(id <mk_ai_bxpDeviceInfoContentProtocol>)protocol;

+ (NSString *)fetchBXPACCContentString:(id <mk_ai_bxpACCContentProtocol>)protocol;

+ (NSString *)fetchBXPTHContentString:(id <mk_ai_bxpTHContentProtocol>)protocol;

+ (NSString *)fetchBXPButtonContentString:(id <mk_ai_bxpButtonContentProtocol>)protocol;

+ (NSString *)fetchNanoBeaconContentString:(id <mk_ai_nanoBeaconProtocol>)protocol;

+ (NSString *)fetchBXPTagContentString:(id <mk_ai_bxpTagContentProtocol>)protocol;

+ (NSString *)fetchBXPTofContentString:(id <mk_ai_bxpTofContentProtocol>)protocol;

+ (NSString *)fetchBXPPirContentString:(id <mk_ai_bxpPirContentProtocol>)protocol;

+ (NSString *)fetchOtherTypeContentString:(id <mk_ai_baseContentProtocol>)protocol;

+ (BOOL)isConfirmOtherBlockProtocol:(id <mk_ai_otherTypeBlockDataProtocol>)protocol;

+ (NSArray *)parseOtherBlockOptionList:(NSString *)content;

@end

NS_ASSUME_NONNULL_END

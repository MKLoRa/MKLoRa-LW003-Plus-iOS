//
//  MKAIBatteryInfoCell.h
//  MKLoRaWAN-AI_Example
//
//  Created by aa on 2026/3/17.
//  Copyright © 2026 aadyx2007@163.com. All rights reserved.
//

#import <MKBaseModuleLibrary/MKBaseCell.h>

NS_ASSUME_NONNULL_BEGIN

@interface MKAIBatteryInfoCellModel : NSObject

@property (nonatomic, copy)NSString *msg;

@property (nonatomic, copy)NSString *workTimes;

@property (nonatomic, copy)NSString *advCount;

@property (nonatomic, copy)NSString *scanTime;

@property (nonatomic, copy)NSString *gpsFixTime;

@property (nonatomic, copy)NSString *axisWakeupTimes;

@property (nonatomic, copy)NSString *powerIndicateTotalTime;

@property (nonatomic, copy)NSString *bleIndicateTotalTime;

@property (nonatomic, copy)NSString *loraIndicateTotalTime;

@property (nonatomic, copy)NSString *gpsIndicateTotalTime;

@property (nonatomic, copy)NSString *wifiIndicateTotalTime;

@property (nonatomic, copy)NSString *loraSendCount;

@property (nonatomic, copy)NSString *loraPowerConsumption;

@property (nonatomic, copy)NSString *batteryPower;

@end

@interface MKAIBatteryInfoCell : MKBaseCell

@property (nonatomic, strong)MKAIBatteryInfoCellModel *dataModel;

+ (MKAIBatteryInfoCell *)initCellWithTableView:(UITableView *)tableView;

@end

NS_ASSUME_NONNULL_END

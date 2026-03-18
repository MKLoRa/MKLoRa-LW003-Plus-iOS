//
//  MKADSelftestVoltageThresholdCell.h
//  MKLoRaWAN-AI_Example
//
//  Created by aa on 2025/4/27.
//  Copyright © 2025 lovexiaoxia. All rights reserved.
//

#import <MKBaseModuleLibrary/MKBaseCell.h>

NS_ASSUME_NONNULL_BEGIN

@interface MKAISelftestVoltageThresholdCellModel : NSObject

/// 当前cell所在的index
@property (nonatomic, assign)NSInteger index;

/// 左侧显示的msg
@property (nonatomic, copy)NSString *msg;

/// 0~20
@property (nonatomic, assign)NSInteger threshold;

@end

@protocol MKAISelftestVoltageThresholdCellDelegate <NSObject>

- (void)ai_selftestVoltageThresholdCell_thresholdChanged:(NSInteger)index threshold:(NSInteger)threshold;

@end

@interface MKAISelftestVoltageThresholdCell : MKBaseCell

@property (nonatomic, strong)MKAISelftestVoltageThresholdCellModel *dataModel;

@property (nonatomic, weak)id <MKAISelftestVoltageThresholdCellDelegate>delegate;

+ (MKAISelftestVoltageThresholdCell *)initCellWithTableView:(UITableView *)tableView;

@end

NS_ASSUME_NONNULL_END

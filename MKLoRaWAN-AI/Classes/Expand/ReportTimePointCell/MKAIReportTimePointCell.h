//
//  MKAIReportTimePointCell.h
//  MKLoRaWAN-AI_Example
//
//  Created by aa on 2022/10/22.
//  Copyright © 2022 aadyx2007@163.com. All rights reserved.
//

#import <MKBaseModuleLibrary/MKBaseCell.h>

NS_ASSUME_NONNULL_BEGIN

@interface MKAIReportTimePointCellModel : NSObject

/// 当前cell所处功能号
@property (nonatomic, assign)NSInteger type;

/// 当前cell在type中的index
@property (nonatomic, assign)NSInteger index;

@property (nonatomic, copy)NSString *msg;

@property (nonatomic, assign)NSInteger hourIndex;

@property (nonatomic, assign)NSInteger timeSpaceIndex;

@end

@protocol MKAIReportTimePointCellDelegate <NSObject>

/// 删除操作
/// @param type type
/// @param index index
- (void)ai_cellDeleteButtonPressed:(NSInteger)type index:(NSInteger)index;

/// 用户选择了hour事件
- (void)ai_hourButtonPressed:(NSInteger)type index:(NSInteger)index;

/// 用户选择了时间间隔事件
- (void)ai_timeSpaceButtonPressed:(NSInteger)type index:(NSInteger)index;

/**
 重新设置cell的子控件位置，主要是删除按钮方面的处理
 */
- (void)ai_cellResetFrame;

/// cell的点击事件，用来重置cell的布局
- (void)ai_cellTapAction;

@end

@interface MKAIReportTimePointCell : MKBaseCell

@property (nonatomic, weak)id <MKAIReportTimePointCellDelegate>delegate;

@property (nonatomic, strong)MKAIReportTimePointCellModel *dataModel;

+ (MKAIReportTimePointCell *)initCellWithTableView:(UITableView *)tableView;

- (BOOL)canReset;
- (void)resetCellFrame;
- (void)resetFlagForFrame;

@end

NS_ASSUME_NONNULL_END

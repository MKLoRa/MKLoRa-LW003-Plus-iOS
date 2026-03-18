//
//  MKAIScanPageCell.h
//  MKLoRaWAN-AI_Example
//
//  Created by aa on 2022/10/19.
//  Copyright © 2022 aadyx2007@163.com. All rights reserved.
//

#import <MKBaseModuleLibrary/MKBaseCell.h>

NS_ASSUME_NONNULL_BEGIN

@protocol MKAIScanPageCellDelegate <NSObject>

/// 连接按钮点击事件
/// @param index 当前cell的row
- (void)ai_scanCellConnectButtonPressed:(NSInteger)index;

@end

@class MKAIScanPageModel;
@interface MKAIScanPageCell : MKBaseCell

@property (nonatomic, strong)MKAIScanPageModel *dataModel;

@property (nonatomic, weak)id <MKAIScanPageCellDelegate>delegate;

+ (MKAIScanPageCell *)initCellWithTableView:(UITableView *)tableView;

@end

NS_ASSUME_NONNULL_END

//
//  MKAITextButtonCell.h
//  MKLoRaWAN-AI_Example
//
//  Created by aa on 2021/5/26.
//  Copyright © 2026 aadyx2007@163.com. All rights reserved.
//

#import <MKBaseModuleLibrary/MKBaseCell.h>

NS_ASSUME_NONNULL_BEGIN

@interface MKAITextButtonCellModel : NSObject

/// cell唯一识别号
@property (nonatomic, assign)NSInteger index;

@property (nonatomic, copy)NSString *leftMsg;

@property (nonatomic, copy)NSString *rightMsg;

@property (nonatomic, copy)NSString *rightButtonTitle;

@end

@protocol MKAITextButtonCellDelegate <NSObject>

/// 用户点击了右侧按钮
/// @param index cell所在序列号
- (void)ai_textButtonCell_buttonAction:(NSInteger)index;

@end

@interface MKAITextButtonCell : MKBaseCell

@property (nonatomic, strong)MKAITextButtonCellModel *dataModel;

@property (nonatomic, weak)id <MKAITextButtonCellDelegate>delegate;

+ (MKAITextButtonCell *)initCellWithTableView:(UITableView *)tableView;

@end

NS_ASSUME_NONNULL_END

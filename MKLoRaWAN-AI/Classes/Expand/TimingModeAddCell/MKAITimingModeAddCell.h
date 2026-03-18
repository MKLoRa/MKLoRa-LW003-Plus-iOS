//
//  MKAITimingModeAddCell.h
//  MKLoRaWAN-AI_Example
//
//  Created by aa on 2022/10/22.
//  Copyright © 2022 aadyx2007@163.com. All rights reserved.
//

#import <MKBaseModuleLibrary/MKBaseCell.h>

NS_ASSUME_NONNULL_BEGIN

@interface MKAITimingModeAddCellModel : NSObject

@property (nonatomic, assign)NSInteger index;

@property (nonatomic, copy)NSString *msg;

@end

@protocol MKAITimingModeAddCellDelegate <NSObject>

- (void)ai_addButtonPressed:(NSInteger)index;

@end

@interface MKAITimingModeAddCell : MKBaseCell

@property (nonatomic, strong)MKAITimingModeAddCellModel *dataModel;

@property (nonatomic, weak)id <MKAITimingModeAddCellDelegate>delegate;

+ (MKAITimingModeAddCell *)initCellWithTableView:(UITableView *)tableView;

@end

NS_ASSUME_NONNULL_END

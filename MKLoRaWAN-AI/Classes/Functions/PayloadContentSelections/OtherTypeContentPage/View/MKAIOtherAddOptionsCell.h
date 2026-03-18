//
//  MKAIOtherAddOptionsCell.h
//  MKLoRaWAN-AI_Example
//
//  Created by aa on 2022/11/2.
//  Copyright © 2022 aadyx2007@163.com. All rights reserved.
//

#import <MKBaseModuleLibrary/MKBaseCell.h>

NS_ASSUME_NONNULL_BEGIN

@interface MKAIOtherAddOptionsCellModel : NSObject

@property (nonatomic, assign)NSInteger index;

@property (nonatomic, copy)NSString *msg;

@end

@protocol MKAIOtherAddOptionsCellDelegate <NSObject>

- (void)ai_otherAddOptionsCellAddPressed:(NSInteger)index;

@end

@interface MKAIOtherAddOptionsCell : MKBaseCell

@property (nonatomic, weak)id <MKAIOtherAddOptionsCellDelegate>delegate;

@property (nonatomic, strong)MKAIOtherAddOptionsCellModel *dataModel;

+ (MKAIOtherAddOptionsCell *)initCellWithTableView:(UITableView *)tableView;

@end

NS_ASSUME_NONNULL_END

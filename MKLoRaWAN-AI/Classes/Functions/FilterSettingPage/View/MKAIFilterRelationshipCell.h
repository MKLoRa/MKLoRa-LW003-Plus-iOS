//
//  MKAIFilterRelationshipCell.h
//  MKLoRaWAN-AI_Example
//
//  Created by aa on 2022/3/16.
//  Copyright © 2022 aadyx2007@163.com. All rights reserved.
//

#import <MKBaseModuleLibrary/MKBaseCell.h>

NS_ASSUME_NONNULL_BEGIN

@interface MKAIFilterRelationshipCellModel : NSObject

@property (nonatomic, assign)NSInteger index;

@property (nonatomic, copy)NSString *msg;

@property (nonatomic, assign)NSInteger dataListIndex;

@property (nonatomic, strong)NSArray *dataList;

@end

@protocol MKAIFilterRelationshipCellDelegate <NSObject>

- (void)ai_filterRelationshipChanged:(NSInteger)index dataListIndex:(NSInteger)dataListIndex;

@end

@interface MKAIFilterRelationshipCell : MKBaseCell

@property (nonatomic, strong)MKAIFilterRelationshipCellModel *dataModel;

@property (nonatomic, weak)id <MKAIFilterRelationshipCellDelegate>delegate;

+ (MKAIFilterRelationshipCell *)initCellWithTableView:(UITableView *)tableView;

@end

NS_ASSUME_NONNULL_END

//
//  MKAISynDataCell.h
//  MKLoRaWAN-AI_Example
//
//  Created by aa on 2021/6/19.
//  Copyright © 2026 aadyx2007@163.com. All rights reserved.
//

#import <MKBaseModuleLibrary/MKBaseCell.h>

NS_ASSUME_NONNULL_BEGIN

@interface MKAISynDataCell : MKBaseCell

@property (nonatomic, strong)NSDictionary *dataModel;

+ (MKAISynDataCell *)initCellWithTableView:(UITableView *)tableView;

+ (CGFloat)fetchCellHeight:(NSDictionary *)dataDic;

@end

NS_ASSUME_NONNULL_END

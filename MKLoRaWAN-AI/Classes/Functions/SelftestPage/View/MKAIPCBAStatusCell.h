//
//  MKAIPCBAStatusCell.h
//  MKLoRaWAN-AI_Example
//
//  Created by aa on 2021/5/25.
//  Copyright © 2026 aadyx2007@163.com. All rights reserved.
//

#import <MKBaseModuleLibrary/MKBaseCell.h>

NS_ASSUME_NONNULL_BEGIN

@interface MKAIPCBAStatusCellModel : NSObject

@property (nonatomic, copy)NSString *value0;

@property (nonatomic, copy)NSString *value1;

@property (nonatomic, copy)NSString *value2;

@end

@interface MKAIPCBAStatusCell : MKBaseCell

@property (nonatomic, strong)MKAIPCBAStatusCellModel *dataModel;

+ (MKAIPCBAStatusCell *)initCellWithTableView:(UITableView *)tableView;

@end

NS_ASSUME_NONNULL_END

//
//  MKAIDebuggerCell.h
//  MKLoRaWAN-AI_Example
//
//  Created by aa on 2021/12/29.
//  Copyright © 2026 aadyx2007@163.com. All rights reserved.
//

#import <MKBaseModuleLibrary/MKBaseCell.h>

NS_ASSUME_NONNULL_BEGIN

@interface MKAIDebuggerCellModel : NSObject

@property (nonatomic, assign)NSInteger index;

@property (nonatomic, copy)NSString *timeMsg;

@property (nonatomic, assign)BOOL selected;

@property (nonatomic, copy)NSString *logInfo;

@end

@protocol MKAIDebuggerCellDelegate <NSObject>

- (void)ai_debuggerCellSelectedChanged:(NSInteger)index selected:(BOOL)selected;

@end

@interface MKAIDebuggerCell : MKBaseCell

@property (nonatomic, strong)MKAIDebuggerCellModel *dataModel;

@property (nonatomic, weak)id <MKAIDebuggerCellDelegate>delegate;

+ (MKAIDebuggerCell *)initCellWithTableView:(UITableView *)tableView;

@end

NS_ASSUME_NONNULL_END

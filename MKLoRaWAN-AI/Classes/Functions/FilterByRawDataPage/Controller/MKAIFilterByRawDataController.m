//
//  MKAIFilterByRawDataController.m
//  MKLoRaWAN-AI_Example
//
//  Created by aa on 2024/7/2.
//  Copyright © 2024 aadyx2007@163.com. All rights reserved.
//

#import "MKAIFilterByRawDataController.h"
#import "MKFilterByRawDataController.h"
#import "MKAIFilterByRawDataModel.h"

@implementation MKAIFilterByRawDataController

- (instancetype)init {
    MKAIFilterByRawDataModel *model = [[MKAIFilterByRawDataModel alloc] init];
    self = [super initWithProtocol:model];
    return self;
}

@end

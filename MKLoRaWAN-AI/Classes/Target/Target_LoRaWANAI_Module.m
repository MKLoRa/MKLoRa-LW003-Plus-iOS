//
//  Target_LoRaWANAI_Module.m
//  MKLoRaWAN-AI_Example
//
//  Created by aa on 2022/6/9.
//  Copyright © 2022 aadyx2007@163.com. All rights reserved.
//

#import "Target_LoRaWANai_Module.h"

#import "MKAIScanController.h"
//
#import "MKLoRaAboutController.h"
#import "MKAIAboutModel.h"

@implementation Target_LoRaWANAI_Module

/// 扫描页面
- (UIViewController *)Action_LoRaWANAI_Module_ScanController:(NSDictionary *)params {
    return [[MKAIScanController alloc] init];
}

/// 关于页面
- (UIViewController *)Action_LoRaWANAI_Module_AboutController:(NSDictionary *)params {
    MKLoRaAboutController *vc = [[MKLoRaAboutController alloc] init];
    vc.protocol = [[MKAIAboutModel alloc] init];
    return vc;
}

@end

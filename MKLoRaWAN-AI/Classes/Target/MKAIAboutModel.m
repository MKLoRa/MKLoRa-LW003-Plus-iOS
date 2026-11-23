//
//  MKAIAboutModel.m
//  MKLoRaWAN-AI
//
//  Created by aa on 2026/11/23.
//  Copyright © 2026 aadyx2007@163.com. All rights reserved.
//

#import "MKAIAboutModel.h"

#import "MKMacroDefines.h"

@implementation MKAIAboutModel

- (instancetype)init {
    if (self = [super init]) {
        self.appName = @"LW003 Plus";
        self.appVersionLabel = @"APP Version:1.0.0";
        self.firmwareLabel = @"FW Version:1.0";
    }
    return self;
}

- (UIImage *)aboutIcon {
    return LOADICON(@"MKLoRaWAN-AI", @"MKAIAboutModel", @"ai_aboutIcon.png");
}

- (UIImage *)bottomIcon {
    return LOADICON(@"MKLoRaWAN-AI", @"MKAIAboutModel", @"ai_aboutBottomIcon.png");
}

@end

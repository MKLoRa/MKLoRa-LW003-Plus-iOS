//
//  MKAIPayloadContentModel.m
//  MKLoRaWAN-AI
//

#import "MKAIPayloadContentModel.h"

#import "MKLoRaBeaconContentController.h"
#import "MKLoRaBXPAccContentController.h"
#import "MKLoRaBXPBeaconContentController.h"
#import "MKLoRaBXPButtonContentController.h"
#import "MKLoRaBXPInfoContentController.h"
#import "MKLoRaBXPTagContentController.h"
#import "MKLoRaBXPTHContentController.h"
#import "MKLoRaPirContentController.h"
#import "MKLoRaTofContentController.h"
#import "MKLoRaNanoBeaconContentController.h"
#import "MKLoRaOtherTypeContentController.h"
#import "MKLoRaTLMContentController.h"
#import "MKLoRaUIDContentController.h"
#import "MKLoRaURLContentController.h"

#import "MKAIBeaconContentModel.h"
#import "MKAIBXPAccContentModel.h"
#import "MKAIBXPBeaconContentModel.h"
#import "MKAIBXPButtonContentModel.h"
#import "MKAIBXPInfoContentModel.h"
#import "MKAIBXPTagContentModel.h"
#import "MKAIBXPTHContentModel.h"
#import "MKAIPirContentModel.h"
#import "MKAITofContentModel.h"
#import "MKAINanoBeaconContentModel.h"
#import "MKAIOtherTypeContentModel.h"
#import "MKAITLMContentModel.h"
#import "MKAIUIDContentModel.h"
#import "MKAIURLContentModel.h"

@implementation MKAIPayloadContentModel

- (UIViewController *)beaconContentViewController {
    MKLoRaBeaconContentController *vc = [[MKLoRaBeaconContentController alloc] init];
    vc.protocol = [[MKAIBeaconContentModel alloc] init];
    return vc;
}

- (UIViewController *)uidContentViewController {
    MKLoRaUIDContentController *vc = [[MKLoRaUIDContentController alloc] init];
    vc.protocol = [[MKAIUIDContentModel alloc] init];
    return vc;
}

- (UIViewController *)urlContentViewController {
    MKLoRaURLContentController *vc = [[MKLoRaURLContentController alloc] init];
    vc.protocol = [[MKAIURLContentModel alloc] init];
    return vc;
}

- (UIViewController *)tlmContentViewController {
    MKLoRaTLMContentController *vc = [[MKLoRaTLMContentController alloc] init];
    vc.protocol = [[MKAITLMContentModel alloc] init];
    return vc;
}

- (UIViewController *)bxpBeaconContentViewController {
    MKLoRaBXPBeaconContentController *vc = [[MKLoRaBXPBeaconContentController alloc] init];
    vc.protocol = [[MKAIBXPBeaconContentModel alloc] init];
    return vc;
}

- (UIViewController *)bxpInfoContentViewController {
    MKLoRaBXPInfoContentController *vc = [[MKLoRaBXPInfoContentController alloc] init];
    vc.protocol = [[MKAIBXPInfoContentModel alloc] init];
    return vc;
}

- (UIViewController *)bxpAccContentViewController {
    MKLoRaBXPAccContentController *vc = [[MKLoRaBXPAccContentController alloc] init];
    vc.protocol = [[MKAIBXPAccContentModel alloc] init];
    return vc;
}

- (UIViewController *)bxpTHContentViewController {
    MKLoRaBXPTHContentController *vc = [[MKLoRaBXPTHContentController alloc] init];
    vc.protocol = [[MKAIBXPTHContentModel alloc] init];
    return vc;
}

- (UIViewController *)bxpButtonContentViewController {
    MKLoRaBXPButtonContentController *vc = [[MKLoRaBXPButtonContentController alloc] init];
    vc.protocol = [[MKAIBXPButtonContentModel alloc] init];
    return vc;
}

- (UIViewController *)bxpTagContentViewController {
    MKLoRaBXPTagContentController *vc = [[MKLoRaBXPTagContentController alloc] init];
    vc.protocol = [[MKAIBXPTagContentModel alloc] init];
    return vc;
}

- (UIViewController *)otherContentViewController {
    MKLoRaOtherTypeContentController *vc = [[MKLoRaOtherTypeContentController alloc] init];
    vc.protocol = [[MKAIOtherTypeContentModel alloc] init];
    return vc;
}

- (UIViewController *)tofContentViewController {
    MKLoRaTofContentController *vc = [[MKLoRaTofContentController alloc] init];
    vc.protocol = [[MKAITofContentModel alloc] init];
    return vc;
}

- (UIViewController *)pirContentViewController {
    MKLoRaPirContentController *vc = [[MKLoRaPirContentController alloc] init];
    vc.protocol = [[MKAIPirContentModel alloc] init];
    return vc;
}

- (UIViewController *)nanoBeaconContentViewController {
    MKLoRaNanoBeaconContentController *vc = [[MKLoRaNanoBeaconContentController alloc] init];
    vc.protocol = [[MKAINanoBeaconContentModel alloc] init];
    return vc;
}

- (BOOL)payloadContentPageShowNanoBeacon {
    return YES;
}

@end

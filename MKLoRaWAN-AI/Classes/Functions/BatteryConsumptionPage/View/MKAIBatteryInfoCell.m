//
//  MKAIBatteryInfoCell.m
//  MKLoRaWAN-AI_Example
//
//  Created by aa on 2026/3/17.
//  Copyright © 2026 aadyx2007@163.com. All rights reserved.
//

#import "MKAIBatteryInfoCell.h"

#import "Masonry.h"

#import "MKMacroDefines.h"
#import "UIView+MKAdd.h"

#import "MKCustomUIAdopter.h"

@implementation MKAIBatteryInfoCellModel
@end

@interface MKAIBatteryInfoCell ()

@property (nonatomic, strong)UILabel *msgLabel;

@property (nonatomic, strong)UILabel *workTimeLabel;

@property (nonatomic, strong)UILabel *advCountLabel;

@property (nonatomic, strong)UILabel *scanTimeLabel;

@property (nonatomic, strong)UILabel *gpsFixTimeLabel;

@property (nonatomic, strong)UILabel *axisWakeupTimesLabel;

@property (nonatomic, strong)UILabel *powerIndicateTotalTimeLabel;

@property (nonatomic, strong)UILabel *bleIndicateTotalTimeLabel;

@property (nonatomic, strong)UILabel *loraIndicateTotalTimeLabel;

@property (nonatomic, strong)UILabel *gpsIndicateTotalTimeLabel;

@property (nonatomic, strong)UILabel *wifiIndicateTotalTimeLabel;

@property (nonatomic, strong)UILabel *loraSendCountLabel;

@property (nonatomic, strong)UILabel *loraPowerLabel;

@property (nonatomic, strong)UILabel *batteryPowerLabel;

@end

@implementation MKAIBatteryInfoCell

+ (MKAIBatteryInfoCell *)initCellWithTableView:(UITableView *)tableView {
    MKAIBatteryInfoCell *cell = [tableView dequeueReusableCellWithIdentifier:@"MKAIBatteryInfoCellIdenty"];
    if (!cell) {
        cell = [[MKAIBatteryInfoCell alloc] initWithStyle:UITableViewCellStyleDefault reuseIdentifier:@"MKAIBatteryInfoCellIdenty"];
    }
    return cell;
}

- (instancetype)initWithStyle:(UITableViewCellStyle)style reuseIdentifier:(NSString *)reuseIdentifier {
    if (self = [super initWithStyle:style reuseIdentifier:reuseIdentifier]) {
        [self.contentView addSubview:self.msgLabel];
        [self.contentView addSubview:self.workTimeLabel];
        [self.contentView addSubview:self.advCountLabel];
        [self.contentView addSubview:self.scanTimeLabel];
        [self.contentView addSubview:self.gpsFixTimeLabel];
        [self.contentView addSubview:self.axisWakeupTimesLabel];
        [self.contentView addSubview:self.powerIndicateTotalTimeLabel];
        [self.contentView addSubview:self.bleIndicateTotalTimeLabel];
        [self.contentView addSubview:self.loraIndicateTotalTimeLabel];
        [self.contentView addSubview:self.gpsIndicateTotalTimeLabel];
        [self.contentView addSubview:self.wifiIndicateTotalTimeLabel];
        [self.contentView addSubview:self.loraPowerLabel];
        [self.contentView addSubview:self.loraSendCountLabel];
        [self.contentView addSubview:self.batteryPowerLabel];
    }
    return self;
}

- (void)layoutSubviews {
    [super layoutSubviews];
    [self.msgLabel mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.mas_equalTo(15.f);
        make.right.mas_equalTo(-15.f);
        make.top.mas_equalTo(10.f);
        make.height.mas_equalTo(MKFont(15.f).lineHeight);
    }];
    [self.workTimeLabel mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.mas_equalTo(15.f);
        make.right.mas_equalTo(-15.f);
        make.top.mas_equalTo(self.msgLabel.mas_bottom).mas_offset(10.f);
        make.height.mas_equalTo(MKFont(13.f).lineHeight);
    }];
    [self.advCountLabel mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.mas_equalTo(15.f);
        make.right.mas_equalTo(-15.f);
        make.top.mas_equalTo(self.workTimeLabel.mas_bottom).mas_offset(10.f);
        make.height.mas_equalTo(MKFont(13.f).lineHeight);
    }];
    [self.scanTimeLabel mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.mas_equalTo(15.f);
        make.right.mas_equalTo(-15.f);
        make.top.mas_equalTo(self.advCountLabel.mas_bottom).mas_offset(10.f);
        make.height.mas_equalTo(MKFont(13.f).lineHeight);
    }];
    [self.gpsFixTimeLabel mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.mas_equalTo(15.f);
        make.right.mas_equalTo(-15.f);
        make.top.mas_equalTo(self.scanTimeLabel.mas_bottom).mas_offset(10.f);
        make.height.mas_equalTo(MKFont(13.f).lineHeight);
    }];
    [self.axisWakeupTimesLabel mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.mas_equalTo(15.f);
        make.right.mas_equalTo(-15.f);
        make.top.mas_equalTo(self.gpsFixTimeLabel.mas_bottom).mas_offset(10.f);
        make.height.mas_equalTo(MKFont(13.f).lineHeight);
    }];
    [self.powerIndicateTotalTimeLabel mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.mas_equalTo(15.f);
        make.right.mas_equalTo(-15.f);
        make.top.mas_equalTo(self.axisWakeupTimesLabel.mas_bottom).mas_offset(10.f);
        make.height.mas_equalTo(MKFont(13.f).lineHeight);
    }];
    [self.bleIndicateTotalTimeLabel mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.mas_equalTo(15.f);
        make.right.mas_equalTo(-15.f);
        make.top.mas_equalTo(self.powerIndicateTotalTimeLabel.mas_bottom).mas_offset(10.f);
        make.height.mas_equalTo(MKFont(13.f).lineHeight);
    }];
    [self.loraIndicateTotalTimeLabel mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.mas_equalTo(15.f);
        make.right.mas_equalTo(-15.f);
        make.top.mas_equalTo(self.bleIndicateTotalTimeLabel.mas_bottom).mas_offset(10.f);
        make.height.mas_equalTo(MKFont(13.f).lineHeight);
    }];
    [self.gpsIndicateTotalTimeLabel mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.mas_equalTo(15.f);
        make.right.mas_equalTo(-15.f);
        make.top.mas_equalTo(self.loraIndicateTotalTimeLabel.mas_bottom).mas_offset(10.f);
        make.height.mas_equalTo(MKFont(13.f).lineHeight);
    }];
    [self.wifiIndicateTotalTimeLabel mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.mas_equalTo(15.f);
        make.right.mas_equalTo(-15.f);
        make.top.mas_equalTo(self.gpsIndicateTotalTimeLabel.mas_bottom).mas_offset(10.f);
        make.height.mas_equalTo(MKFont(13.f).lineHeight);
    }];
    [self.loraSendCountLabel mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.mas_equalTo(15.f);
        make.right.mas_equalTo(-15.f);
        make.top.mas_equalTo(self.wifiIndicateTotalTimeLabel.mas_bottom).mas_offset(10.f);
        make.height.mas_equalTo(MKFont(13.f).lineHeight);
    }];
    [self.loraPowerLabel mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.mas_equalTo(15.f);
        make.right.mas_equalTo(-15.f);
        make.top.mas_equalTo(self.loraSendCountLabel.mas_bottom).mas_offset(10.f);
        make.height.mas_equalTo(MKFont(13.f).lineHeight);
    }];
    [self.batteryPowerLabel mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.mas_equalTo(15.f);
        make.right.mas_equalTo(-15.f);
        make.top.mas_equalTo(self.loraPowerLabel.mas_bottom).mas_offset(10.f);
        make.height.mas_equalTo(MKFont(13.f).lineHeight);
    }];
}

#pragma mark - setter
- (void)setDataModel:(MKAIBatteryInfoCellModel *)dataModel {
    _dataModel = nil;
    _dataModel = dataModel;
    if (!_dataModel || ![_dataModel isKindOfClass:MKAIBatteryInfoCellModel.class]) {
        return;
    }
    self.msgLabel.text = SafeStr(_dataModel.msg);
    self.workTimeLabel.text = [SafeStr(_dataModel.workTimes) stringByAppendingString:@" s"];
    self.advCountLabel.text = [SafeStr(_dataModel.advCount) stringByAppendingString:@" times"];
    self.scanTimeLabel.text = [SafeStr(_dataModel.scanTime) stringByAppendingString:@"s"];
    self.gpsFixTimeLabel.text = [SafeStr(_dataModel.gpsFixTime) stringByAppendingString:@"s"];
    self.axisWakeupTimesLabel.text = [SafeStr(_dataModel.axisWakeupTimes) stringByAppendingString:@"s"];
    self.powerIndicateTotalTimeLabel.text = [SafeStr(_dataModel.powerIndicateTotalTime) stringByAppendingString:@"s"];
    self.bleIndicateTotalTimeLabel.text = [SafeStr(_dataModel.bleIndicateTotalTime) stringByAppendingString:@"s"];
    self.loraIndicateTotalTimeLabel.text = [SafeStr(_dataModel.loraIndicateTotalTime) stringByAppendingString:@"s"];
    self.gpsIndicateTotalTimeLabel.text = [SafeStr(_dataModel.gpsIndicateTotalTime) stringByAppendingString:@"s"];
    self.wifiIndicateTotalTimeLabel.text = [SafeStr(_dataModel.wifiIndicateTotalTime) stringByAppendingString:@"s"];
    self.loraPowerLabel.text = [SafeStr(_dataModel.loraPowerConsumption) stringByAppendingString:@" mAS"];
    self.loraSendCountLabel.text = [SafeStr(_dataModel.loraSendCount) stringByAppendingString:@" times"];
    self.batteryPowerLabel.text = [NSString stringWithFormat:@"%.3f %@",([_dataModel.batteryPower integerValue] * 0.001),@"mAH"];
}

#pragma mark - getter
- (UILabel *)msgLabel {
    if (!_msgLabel) {
        _msgLabel = [[UILabel alloc] init];
        _msgLabel.textColor = DEFAULT_TEXT_COLOR;
        _msgLabel.textAlignment = NSTextAlignmentLeft;
        _msgLabel.font = MKFont(15.f);
    }
    return _msgLabel;
}

- (UILabel *)workTimeLabel {
    if (!_workTimeLabel) {
        _workTimeLabel = [self fetchValueLabel];
    }
    return _workTimeLabel;
}

- (UILabel *)advCountLabel {
    if (!_advCountLabel) {
        _advCountLabel = [self fetchValueLabel];
    }
    return _advCountLabel;
}

- (UILabel *)scanTimeLabel {
    if (!_scanTimeLabel) {
        _scanTimeLabel = [self fetchValueLabel];
    }
    return _scanTimeLabel;
}

- (UILabel *)gpsFixTimeLabel {
    if (!_gpsFixTimeLabel) {
        _gpsFixTimeLabel = [self fetchValueLabel];
    }
    return _gpsFixTimeLabel;
}

- (UILabel *)axisWakeupTimesLabel {
    if (!_axisWakeupTimesLabel) {
        _axisWakeupTimesLabel = [self fetchValueLabel];
    }
    return _axisWakeupTimesLabel;
}

- (UILabel *)powerIndicateTotalTimeLabel {
    if (!_powerIndicateTotalTimeLabel) {
        _powerIndicateTotalTimeLabel = [self fetchValueLabel];
    }
    return _powerIndicateTotalTimeLabel;
}

- (UILabel *)bleIndicateTotalTimeLabel {
    if (!_bleIndicateTotalTimeLabel) {
        _bleIndicateTotalTimeLabel = [self fetchValueLabel];
    }
    return _bleIndicateTotalTimeLabel;
}

- (UILabel *)loraIndicateTotalTimeLabel {
    if (!_loraIndicateTotalTimeLabel) {
        _loraIndicateTotalTimeLabel = [self fetchValueLabel];
    }
    return _loraIndicateTotalTimeLabel;
}

- (UILabel *)gpsIndicateTotalTimeLabel {
    if (!_gpsIndicateTotalTimeLabel) {
        _gpsIndicateTotalTimeLabel = [self fetchValueLabel];
    }
    return _gpsIndicateTotalTimeLabel;
}

- (UILabel *)wifiIndicateTotalTimeLabel {
    if (!_wifiIndicateTotalTimeLabel) {
        _wifiIndicateTotalTimeLabel = [self fetchValueLabel];
    }
    return _wifiIndicateTotalTimeLabel;
}

- (UILabel *)loraSendCountLabel {
    if (!_loraSendCountLabel) {
        _loraSendCountLabel = [self fetchValueLabel];
    }
    return _loraSendCountLabel;
}

- (UILabel *)loraPowerLabel {
    if (!_loraPowerLabel) {
        _loraPowerLabel = [self fetchValueLabel];
    }
    return _loraPowerLabel;
}

- (UILabel *)batteryPowerLabel {
    if (!_batteryPowerLabel) {
        _batteryPowerLabel = [self fetchValueLabel];
    }
    return _batteryPowerLabel;
}

- (UILabel *)fetchValueLabel {
    UILabel *label = [[UILabel alloc] init];
    label.textColor = DEFAULT_TEXT_COLOR;
    label.textAlignment = NSTextAlignmentLeft;
    label.font = MKFont(13.f);
    return label;
}

@end

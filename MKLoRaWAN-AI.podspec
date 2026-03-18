#
# Be sure to run `pod lib lint MKLoRaWAN-AI.podspec' to ensure this is a
# valid spec before submitting.
#
# Any lines starting with a # are optional, but their use is encouraged
# To learn more about a Podspec see https://guides.cocoapods.org/syntax/podspec.html
#

Pod::Spec.new do |s|
  s.name             = 'MKLoRaWAN-AI'
  s.version          = '0.0.1'
  s.summary          = 'A short description of MKLoRaWAN-AI.'

# This description is used to generate tags and improve search results.
#   * Think: What does it do? Why did you write it? What is the focus?
#   * Try to keep it short, snappy and to the point.
#   * Write the description between the DESC delimiters below.
#   * Finally, don't worry about the indent, CocoaPods strips it!

  s.description      = <<-DESC
TODO: Add long description of the pod here.
                       DESC

  s.homepage         = 'https://github.com/lovexiaoxia/MKLoRaWAN-AI'
  # s.screenshots     = 'www.example.com/screenshots_1', 'www.example.com/screenshots_2'
  s.license          = { :type => 'MIT', :file => 'LICENSE' }
  s.author           = { 'lovexiaoxia' => 'aadyx2007@163.com' }
  s.source           = { :git => 'https://github.com/lovexiaoxia/MKLoRaWAN-AI.git', :tag => s.version.to_s }
  # s.social_media_url = 'https://twitter.com/<TWITTER_USERNAME>'

  s.ios.deployment_target = '14.0'
  
  s.resource_bundles = {
    'MKLoRaWAN-AI' => ['MKLoRaWAN-AI/Assets/*.*']
  }
  
  s.subspec 'CTMediator' do |ss|
    ss.source_files = 'MKLoRaWAN-AI/Classes/CTMediator/**'
    
    ss.dependency 'MKBaseModuleLibrary'
    
    ss.dependency 'CTMediator'
  end
  
  s.subspec 'DatabaseManager' do |ss|
    
    ss.subspec 'SyncDatabase' do |sss|
      sss.source_files = 'MKLoRaWAN-AI/Classes/DatabaseManager/SyncDatabase/**'
    end
    
    ss.subspec 'LogDatabase' do |sss|
      sss.source_files = 'MKLoRaWAN-AI/Classes/DatabaseManager/LogDatabase/**'
    end
    
    ss.dependency 'MKBaseModuleLibrary'
    
    ss.dependency 'FMDB'
  end
  
  s.subspec 'SDK' do |ss|
    ss.source_files = 'MKLoRaWAN-AI/Classes/SDK/**'
    
    ss.dependency 'MKBaseBleModule'
  end
  
  s.subspec 'Target' do |ss|
    ss.source_files = 'MKLoRaWAN-AI/Classes/Target/**'
    
    ss.dependency 'MKLoRaWAN-AI/Functions'
  end
  
  s.subspec 'ConnectModule' do |ss|
    ss.source_files = 'MKLoRaWAN-AI/Classes/ConnectModule/**'
    
    ss.dependency 'MKLoRaWAN-AI/SDK'
    
    ss.dependency 'MKBaseModuleLibrary'
  end
  
  s.subspec 'Expand' do |ss|
    
    ss.subspec 'TextButtonCell' do |sss|
      sss.source_files = 'MKLoRaWAN-AI/Classes/Expand/TextButtonCell/**'
    end
    
    ss.subspec 'ReportTimePointCell' do |sss|
      sss.source_files = 'MKLoRaWAN-AI/Classes/Expand/ReportTimePointCell/**'
    end
    
    ss.subspec 'TimingModeAddCell' do |sss|
      sss.source_files = 'MKLoRaWAN-AI/Classes/Expand/TimingModeAddCell/**'
    end
    
    ss.dependency 'MKBaseModuleLibrary'
    ss.dependency 'MKCustomUIModule'
  end
  
  s.subspec 'Functions' do |ss|
    
    ss.subspec 'ScanTimePointModel' do |sss|
      sss.source_files = 'MKLoRaWAN-AI/Classes/Functions/ScanTimePointModel/**'
    end
    
    ss.subspec 'AboutPage' do |sss|
      sss.subspec 'Controller' do |ssss|
        ssss.source_files = 'MKLoRaWAN-AI/Classes/Functions/AboutPage/Controller/**'
      end
    end
    
    ss.subspec 'AlarmPayloadSettingsPage' do |sss|
      
      sss.subspec 'Controller' do |ssss|
        ssss.source_files = 'MKLoRaWAN-AI/Classes/Functions/AlarmPayloadSettingsPage/Controller/**'
        
        ssss.dependency 'MKLoRaWAN-AI/Functions/AlarmPayloadSettingsPage/Model'
      end
      
      sss.subspec 'Model' do |ssss|
        ssss.source_files = 'MKLoRaWAN-AI/Classes/Functions/AlarmPayloadSettingsPage/Model/**'
      end
      
    end
    
    ss.subspec 'AxisSettingPage' do |sss|
      
      sss.subspec 'Controller' do |ssss|
        ssss.source_files = 'MKLoRaWAN-AI/Classes/Functions/AxisSettingPage/Controller/**'
        
        ssss.dependency 'MKLoRaWAN-AI/Functions/AxisSettingPage/Model'
      end
      
      sss.subspec 'Model' do |ssss|
        ssss.source_files = 'MKLoRaWAN-AI/Classes/Functions/AxisSettingPage/Model/**'
      end
      
    end
    
    ss.subspec 'BatteryConsumptionPage' do |sss|
      sss.subspec 'Controller' do |ssss|
        ssss.source_files = 'MKLoRaWAN-AI/Classes/Functions/BatteryConsumptionPage/Controller/**'
        
        ssss.dependency 'MKLoRaWAN-AI/Functions/BatteryConsumptionPage/Model'
        ssss.dependency 'MKLoRaWAN-AI/Functions/BatteryConsumptionPage/View'
      end
      
      sss.subspec 'Model' do |ssss|
        ssss.source_files = 'MKLoRaWAN-AI/Classes/Functions/BatteryConsumptionPage/Model/**'
      end
      
      sss.subspec 'View' do |ssss|
        ssss.source_files = 'MKLoRaWAN-AI/Classes/Functions/BatteryConsumptionPage/View/**'
      end
    end
    
    ss.subspec 'BleGatewaySettingsPage' do |sss|
      sss.subspec 'Controller' do |ssss|
        ssss.source_files = 'MKLoRaWAN-AI/Classes/Functions/BleGatewaySettingsPage/Controller/**'
        
        ssss.dependency 'MKLoRaWAN-AI/Functions/BleGatewaySettingsPage/Model'
        
        ssss.dependency 'MKLoRaWAN-AI/Functions/ScanReportPage/Controller'
        ssss.dependency 'MKLoRaWAN-AI/Functions/FilterSettingPage/Controller'
        ssss.dependency 'MKLoRaWAN-AI/Functions/PayloadContentPage/Controller'
      end
      sss.subspec 'Model' do |ssss|
        ssss.source_files = 'MKLoRaWAN-AI/Classes/Functions/BleGatewaySettingsPage/Model/**'
      end
    end
    
    ss.subspec 'BleSettingsPage' do |sss|
      sss.subspec 'Controller' do |ssss|
        ssss.source_files = 'MKLoRaWAN-AI/Classes/Functions/BleSettingsPage/Controller/**'
        
        ssss.dependency 'MKLoRaWAN-AI/Functions/BleSettingsPage/Model'
        ssss.dependency 'MKLoRaWAN-AI/Functions/BleSettingsPage/View'
      end
      
      sss.subspec 'Model' do |ssss|
        ssss.source_files = 'MKLoRaWAN-AI/Classes/Functions/BleSettingsPage/Model/**'
      end
      
      sss.subspec 'View' do |ssss|
        ssss.source_files = 'MKLoRaWAN-AI/Classes/Functions/BleSettingsPage/View/**'
      end
    end
    
    ss.subspec 'DebuggerPage' do |sss|
      
      sss.subspec 'Controller' do |ssss|
        ssss.source_files = 'MKLoRaWAN-AI/Classes/Functions/DebuggerPage/Controller/**'
        
        ssss.dependency 'MKLoRaWAN-AI/Functions/DebuggerPage/View'
      end
      
      sss.subspec 'View' do |ssss|
        ssss.source_files = 'MKLoRaWAN-AI/Classes/Functions/DebuggerPage/View/**'
      end
      
    end
    
    ss.subspec 'DeviceInfoPage' do |sss|
      sss.subspec 'Controller' do |ssss|
        ssss.source_files = 'MKLoRaWAN-AI/Classes/Functions/DeviceInfoPage/Controller/**'
        
        ssss.dependency 'MKLoRaWAN-AI/Functions/DeviceInfoPage/Model'
        
        ssss.dependency 'MKLoRaWAN-AI/Functions/UpdatePage/Controller'
        ssss.dependency 'MKLoRaWAN-AI/Functions/SelftestPage/Controller'
        ssss.dependency 'MKLoRaWAN-AI/Functions/DebuggerPage/Controller'
        ssss.dependency 'MKLoRaWAN-AI/Functions/BatteryConsumptionPage/Controller'
        
      end
      sss.subspec 'Model' do |ssss|
        ssss.source_files = 'MKLoRaWAN-AI/Classes/Functions/DeviceInfoPage/Model/**'
      end
    end
    
    ss.subspec 'DeviceSettingsPage' do |sss|
      sss.subspec 'Controller' do |ssss|
        ssss.source_files = 'MKLoRaWAN-AI/Classes/Functions/DeviceSettingsPage/Controller/**'
        
        ssss.dependency 'MKLoRaWAN-AI/Functions/DeviceSettingsPage/Model'
        
        ssss.dependency 'MKLoRaWAN-AI/Functions/SynDataPage/Controller'
        ssss.dependency 'MKLoRaWAN-AI/Functions/IndicatorSettingPage/Controller'
        ssss.dependency 'MKLoRaWAN-AI/Functions/DeviceInfoPage/Controller'
        ssss.dependency 'MKLoRaWAN-AI/Functions/OnOffSettingsPage/Controller'
        
      end
      
      sss.subspec 'Model' do |ssss|
        ssss.source_files = 'MKLoRaWAN-AI/Classes/Functions/DeviceSettingsPage/Model/**'
      end
      
    end
    
    ss.subspec 'FilterByRawDataPage' do |sss|
      sss.subspec 'Controller' do |ssss|
        ssss.source_files = 'MKLoRaWAN-AI/Classes/Functions/FilterByRawDataPage/Controller/**'
        
        ssss.dependency 'MKLoRaWAN-AI/Functions/FilterByRawDataPage/Model'
      end
      
      sss.subspec 'Model' do |ssss|
        ssss.source_files = 'MKLoRaWAN-AI/Classes/Functions/FilterByRawDataPage/Model/**'
      end
      
    end
    
    ss.subspec 'FilterSettingPage' do |sss|
      sss.subspec 'Controller' do |ssss|
        ssss.source_files = 'MKLoRaWAN-AI/Classes/Functions/FilterSettingPage/Controller/**'
      
        ssss.dependency 'MKLoRaWAN-AI/Functions/FilterSettingPage/Model'
        ssss.dependency 'MKLoRaWAN-AI/Functions/FilterSettingPage/View'
        
        ssss.dependency 'MKLoRaWAN-AI/Functions/FilterByRawDataPage/Controller'
      end
    
      sss.subspec 'Model' do |ssss|
        ssss.source_files = 'MKLoRaWAN-AI/Classes/Functions/FilterSettingPage/Model/**'
      end
      
      sss.subspec 'View' do |ssss|
        ssss.source_files = 'MKLoRaWAN-AI/Classes/Functions/FilterSettingPage/View/**'
      end
    end
    
    ss.subspec 'GeneralPage' do |sss|
      sss.subspec 'Controller' do |ssss|
        ssss.source_files = 'MKLoRaWAN-AI/Classes/Functions/GeneralPage/Controller/**'
        
        ssss.dependency 'MKLoRaWAN-AI/Functions/GeneralPage/Model'
        
        ssss.dependency 'MKLoRaWAN-AI/Functions/GpsFixSettingsPage'
        ssss.dependency 'MKLoRaWAN-AI/Functions/THSettingsPage'
        ssss.dependency 'MKLoRaWAN-AI/Functions/BleSettingsPage'
        ssss.dependency 'MKLoRaWAN-AI/Functions/TimingReportSettingPage'
        ssss.dependency 'MKLoRaWAN-AI/Functions/AxisSettingPage'
        
      end
      
      sss.subspec 'Model' do |ssss|
        ssss.source_files = 'MKLoRaWAN-AI/Classes/Functions/GeneralPage/Model/**'
      end
      
    end
    
    ss.subspec 'IndicatorSettingPage' do |sss|
      sss.subspec 'Controller' do |ssss|
        ssss.source_files = 'MKLoRaWAN-AI/Classes/Functions/IndicatorSettingPage/Controller/**'
        
        ssss.dependency 'MKLoRaWAN-AI/Functions/IndicatorSettingPage/Model'
      end
      
      sss.subspec 'Model' do |ssss|
        ssss.source_files = 'MKLoRaWAN-AI/Classes/Functions/IndicatorSettingPage/Model/**'
      end
      
    end
    
    ss.subspec 'LoRaApplicationPage' do |sss|
      sss.subspec 'Controller' do |ssss|
        ssss.source_files = 'MKLoRaWAN-AI/Classes/Functions/LoRaApplicationPage/Controller/**'
        
        ssss.dependency 'MKLoRaWAN-AI/Functions/LoRaApplicationPage/Model'
        
        ssss.dependency 'MKLoRaWAN-AI/Functions/MulticaseGroupPage/Controller'
        ssss.dependency 'MKLoRaWAN-AI/Functions/MessageTypePage/Controller'
      end
      
      sss.subspec 'Model' do |ssss|
        ssss.source_files = 'MKLoRaWAN-AI/Classes/Functions/LoRaApplicationPage/Model/**'
      end
      
    end
    
    ss.subspec 'LoRaPage' do |sss|
      sss.subspec 'Controller' do |ssss|
        ssss.source_files = 'MKLoRaWAN-AI/Classes/Functions/LoRaPage/Controller/**'
        
        ssss.dependency 'MKLoRaWAN-AI/Functions/LoRaPage/Model'
        
        ssss.dependency 'MKLoRaWAN-AI/Functions/LoRaSettingPage/Controller'
        ssss.dependency 'MKLoRaWAN-AI/Functions/LoRaApplicationPage/Controller'
      end
      
      sss.subspec 'Model' do |ssss|
        ssss.source_files = 'MKLoRaWAN-AI/Classes/Functions/LoRaPage/Model/**'
      end
      
    end
    
    ss.subspec 'LoRaSettingPage' do |sss|
      sss.subspec 'Controller' do |ssss|
        ssss.source_files = 'MKLoRaWAN-AI/Classes/Functions/LoRaSettingPage/Controller/**'
        
        ssss.dependency 'MKLoRaWAN-AI/Functions/LoRaSettingPage/Model'
      end
      
      sss.subspec 'Model' do |ssss|
        ssss.source_files = 'MKLoRaWAN-AI/Classes/Functions/LoRaSettingPage/Model/**'
      end
      
    end
    
    ss.subspec 'MessageTypePage' do |sss|
      sss.subspec 'Controller' do |ssss|
        ssss.source_files = 'MKLoRaWAN-AI/Classes/Functions/MessageTypePage/Controller/**'
        
        ssss.dependency 'MKLoRaWAN-AI/Functions/MessageTypePage/Model'
      end
      
      sss.subspec 'Model' do |ssss|
        ssss.source_files = 'MKLoRaWAN-AI/Classes/Functions/MessageTypePage/Model/**'
      end
      
    end
    
    ss.subspec 'MotionReportSettingPage' do |sss|
      sss.subspec 'Controller' do |ssss|
        ssss.source_files = 'MKLoRaWAN-AI/Classes/Functions/MotionReportSettingPage/Controller/**'
        
        ssss.dependency 'MKLoRaWAN-AI/Functions/MotionReportSettingPage/Model'
      end
      
      sss.subspec 'Model' do |ssss|
        ssss.source_files = 'MKLoRaWAN-AI/Classes/Functions/MotionReportSettingPage/Model/**'
      end
      
    end
    
    ss.subspec 'MulticaseGroupPage' do |sss|
      sss.subspec 'Controller' do |ssss|
        ssss.source_files = 'MKLoRaWAN-AI/Classes/Functions/MulticaseGroupPage/Controller/**'
        
        ssss.dependency 'MKLoRaWAN-AI/Functions/MulticaseGroupPage/Model'
      end
      
      sss.subspec 'Model' do |ssss|
        ssss.source_files = 'MKLoRaWAN-AI/Classes/Functions/MulticaseGroupPage/Model/**'
      end
      
    end
    
    ss.subspec 'OnOffSettingsPage' do |sss|
      sss.subspec 'Controller' do |ssss|
        ssss.source_files = 'MKLoRaWAN-AI/Classes/Functions/OnOffSettingsPage/Controller/**'
        
        ssss.dependency 'MKLoRaWAN-AI/Functions/OnOffSettingsPage/Model'
      end
      
      sss.subspec 'Model' do |ssss|
        ssss.source_files = 'MKLoRaWAN-AI/Classes/Functions/OnOffSettingsPage/Model/**'
      end
      
    end
    
    ss.subspec 'PayloadContentPage' do |sss|
      sss.subspec 'Controller' do |ssss|
        ssss.source_files = 'MKLoRaWAN-AI/Classes/Functions/PayloadContentPage/Controller/**'
                        
        ssss.dependency 'MKLoRaWAN-AI/Functions/PayloadContentSelections'
      end
      
    end
    
    ss.subspec 'PayloadContentSelections' do |sss|
      
      sss.subspec 'BeaconContentPage' do |ssss|
        ssss.subspec 'Controller' do |sssss|
          sssss.source_files = 'MKLoRaWAN-AI/Classes/Functions/PayloadContentSelections/BeaconContentPage/Controller/**'
          sssss.dependency 'MKLoRaWAN-AI/Functions/PayloadContentSelections/BeaconContentPage/Model'
        end
        ssss.subspec 'Model' do |sssss|
          sssss.source_files = 'MKLoRaWAN-AI/Classes/Functions/PayloadContentSelections/BeaconContentPage/Model/**'
        end
      end
      
      sss.subspec 'BXPAccContentPage' do |ssss|
        ssss.subspec 'Controller' do |sssss|
          sssss.source_files = 'MKLoRaWAN-AI/Classes/Functions/PayloadContentSelections/BXPAccContentPage/Controller/**'
          sssss.dependency 'MKLoRaWAN-AI/Functions/PayloadContentSelections/BXPAccContentPage/Model'
        end
        ssss.subspec 'Model' do |sssss|
          sssss.source_files = 'MKLoRaWAN-AI/Classes/Functions/PayloadContentSelections/BXPAccContentPage/Model/**'
        end
      end
      
      sss.subspec 'BXPBeaconContentPage' do |ssss|
        ssss.subspec 'Controller' do |sssss|
          sssss.source_files = 'MKLoRaWAN-AI/Classes/Functions/PayloadContentSelections/BXPBeaconContentPage/Controller/**'
          sssss.dependency 'MKLoRaWAN-AI/Functions/PayloadContentSelections/BXPBeaconContentPage/Model'
        end
        ssss.subspec 'Model' do |sssss|
          sssss.source_files = 'MKLoRaWAN-AI/Classes/Functions/PayloadContentSelections/BXPBeaconContentPage/Model/**'
        end
      end
      
      sss.subspec 'BXPButtonContentPage' do |ssss|
        ssss.subspec 'Controller' do |sssss|
          sssss.source_files = 'MKLoRaWAN-AI/Classes/Functions/PayloadContentSelections/BXPButtonContentPage/Controller/**'
          sssss.dependency 'MKLoRaWAN-AI/Functions/PayloadContentSelections/BXPButtonContentPage/Model'
        end
        ssss.subspec 'Model' do |sssss|
          sssss.source_files = 'MKLoRaWAN-AI/Classes/Functions/PayloadContentSelections/BXPButtonContentPage/Model/**'
        end
      end
      
      sss.subspec 'BXPInfoContentPage' do |ssss|
        ssss.subspec 'Controller' do |sssss|
          sssss.source_files = 'MKLoRaWAN-AI/Classes/Functions/PayloadContentSelections/BXPInfoContentPage/Controller/**'
          sssss.dependency 'MKLoRaWAN-AI/Functions/PayloadContentSelections/BXPInfoContentPage/Model'
        end
        ssss.subspec 'Model' do |sssss|
          sssss.source_files = 'MKLoRaWAN-AI/Classes/Functions/PayloadContentSelections/BXPInfoContentPage/Model/**'
        end
      end
      
      sss.subspec 'BXPTagContentPage' do |ssss|
        ssss.subspec 'Controller' do |sssss|
          sssss.source_files = 'MKLoRaWAN-AI/Classes/Functions/PayloadContentSelections/BXPTagContentPage/Controller/**'
          sssss.dependency 'MKLoRaWAN-AI/Functions/PayloadContentSelections/BXPTagContentPage/Model'
        end
        ssss.subspec 'Model' do |sssss|
          sssss.source_files = 'MKLoRaWAN-AI/Classes/Functions/PayloadContentSelections/BXPTagContentPage/Model/**'
        end
      end
      
      sss.subspec 'BXPTHContentPage' do |ssss|
        ssss.subspec 'Controller' do |sssss|
          sssss.source_files = 'MKLoRaWAN-AI/Classes/Functions/PayloadContentSelections/BXPTHContentPage/Controller/**'
          sssss.dependency 'MKLoRaWAN-AI/Functions/PayloadContentSelections/BXPTHContentPage/Model'
        end
        ssss.subspec 'Model' do |sssss|
          sssss.source_files = 'MKLoRaWAN-AI/Classes/Functions/PayloadContentSelections/BXPTHContentPage/Model/**'
        end
      end
      
      sss.subspec 'MKPirContentPage' do |ssss|
        ssss.subspec 'Controller' do |sssss|
          sssss.source_files = 'MKLoRaWAN-AI/Classes/Functions/PayloadContentSelections/MKPirContentPage/Controller/**'
          sssss.dependency 'MKLoRaWAN-AI/Functions/PayloadContentSelections/MKPirContentPage/Model'
        end
        ssss.subspec 'Model' do |sssss|
          sssss.source_files = 'MKLoRaWAN-AI/Classes/Functions/PayloadContentSelections/MKPirContentPage/Model/**'
        end
      end
      
      sss.subspec 'MKTofContentPage' do |ssss|
        ssss.subspec 'Controller' do |sssss|
          sssss.source_files = 'MKLoRaWAN-AI/Classes/Functions/PayloadContentSelections/MKTofContentPage/Controller/**'
          sssss.dependency 'MKLoRaWAN-AI/Functions/PayloadContentSelections/MKTofContentPage/Model'
        end
        ssss.subspec 'Model' do |sssss|
          sssss.source_files = 'MKLoRaWAN-AI/Classes/Functions/PayloadContentSelections/MKTofContentPage/Model/**'
        end
      end
      
      sss.subspec 'NonaBeaconContentPage' do |ssss|
        ssss.subspec 'Controller' do |sssss|
          sssss.source_files = 'MKLoRaWAN-AI/Classes/Functions/PayloadContentSelections/NonaBeaconContentPage/Controller/**'
          sssss.dependency 'MKLoRaWAN-AI/Functions/PayloadContentSelections/NonaBeaconContentPage/Model'
        end
        ssss.subspec 'Model' do |sssss|
          sssss.source_files = 'MKLoRaWAN-AI/Classes/Functions/PayloadContentSelections/NonaBeaconContentPage/Model/**'
        end
      end
      
      sss.subspec 'OtherTypeContentPage' do |ssss|
        ssss.subspec 'Controller' do |sssss|
          sssss.source_files = 'MKLoRaWAN-AI/Classes/Functions/PayloadContentSelections/OtherTypeContentPage/Controller/**'
          sssss.dependency 'MKLoRaWAN-AI/Functions/PayloadContentSelections/OtherTypeContentPage/Model'
        end
        ssss.subspec 'Model' do |sssss|
          sssss.source_files = 'MKLoRaWAN-AI/Classes/Functions/PayloadContentSelections/OtherTypeContentPage/Model/**'
        end
        ssss.subspec 'View' do |sssss|
          sssss.source_files = 'MKLoRaWAN-AI/Classes/Functions/PayloadContentSelections/OtherTypeContentPage/View/**'
        end
      end
      
      sss.subspec 'TLMContentPage' do |ssss|
        ssss.subspec 'Controller' do |sssss|
          sssss.source_files = 'MKLoRaWAN-AI/Classes/Functions/PayloadContentSelections/TLMContentPage/Controller/**'
          sssss.dependency 'MKLoRaWAN-AI/Functions/PayloadContentSelections/TLMContentPage/Model'
        end
        ssss.subspec 'Model' do |sssss|
          sssss.source_files = 'MKLoRaWAN-AI/Classes/Functions/PayloadContentSelections/TLMContentPage/Model/**'
        end
      end
      
      sss.subspec 'UIDContentPage' do |ssss|
        ssss.subspec 'Controller' do |sssss|
          sssss.source_files = 'MKLoRaWAN-AI/Classes/Functions/PayloadContentSelections/UIDContentPage/Controller/**'
          sssss.dependency 'MKLoRaWAN-AI/Functions/PayloadContentSelections/UIDContentPage/Model'
        end
        ssss.subspec 'Model' do |sssss|
          sssss.source_files = 'MKLoRaWAN-AI/Classes/Functions/PayloadContentSelections/UIDContentPage/Model/**'
        end
      end
      
      sss.subspec 'URLContentPage' do |ssss|
        ssss.subspec 'Controller' do |sssss|
          sssss.source_files = 'MKLoRaWAN-AI/Classes/Functions/PayloadContentSelections/URLContentPage/Controller/**'
          sssss.dependency 'MKLoRaWAN-AI/Functions/PayloadContentSelections/URLContentPage/Model'
        end
        ssss.subspec 'Model' do |sssss|
          sssss.source_files = 'MKLoRaWAN-AI/Classes/Functions/PayloadContentSelections/URLContentPage/Model/**'
        end
      end
      
    end
    
    ss.subspec 'PeriodicImmediatelyPage' do |sss|
      sss.subspec 'Controller' do |ssss|
        ssss.source_files = 'MKLoRaWAN-AI/Classes/Functions/PeriodicImmediatelyPage/Controller/**'
        
        ssss.dependency 'MKLoRaWAN-AI/Functions/PeriodicImmediatelyPage/Model'
        
      end
      
      sss.subspec 'Model' do |ssss|
        ssss.source_files = 'MKLoRaWAN-AI/Classes/Functions/PeriodicImmediatelyPage/Model/**'
      end
      
    end
    
    ss.subspec 'PeriodicReportSettingPage' do |sss|
      sss.subspec 'Controller' do |ssss|
        ssss.source_files = 'MKLoRaWAN-AI/Classes/Functions/PeriodicReportSettingPage/Controller/**'
        
        ssss.dependency 'MKLoRaWAN-AI/Functions/PeriodicReportSettingPage/Model'
        
      end
      
      sss.subspec 'Model' do |ssss|
        ssss.source_files = 'MKLoRaWAN-AI/Classes/Functions/PeriodicReportSettingPage/Model/**'
      end
      
    end
    
    ss.subspec 'PeriodicScanPage' do |sss|
      sss.subspec 'Controller' do |ssss|
        ssss.source_files = 'MKLoRaWAN-AI/Classes/Functions/PeriodicScanPage/Controller/**'
        
        ssss.dependency 'MKLoRaWAN-AI/Functions/PeriodicScanPage/Model'
        
      end
      
      sss.subspec 'Model' do |ssss|
        ssss.source_files = 'MKLoRaWAN-AI/Classes/Functions/PeriodicScanPage/Model/**'
      end
      
    end
    
    ss.subspec 'PeriodicTimingPage' do |sss|
      sss.subspec 'Controller' do |ssss|
        ssss.source_files = 'MKLoRaWAN-AI/Classes/Functions/PeriodicTimingPage/Controller/**'
        
        ssss.dependency 'MKLoRaWAN-AI/Functions/PeriodicTimingPage/Model'
        
        ssss.dependency 'MKLoRaWAN-AI/Functions/ScanTimePointModel'
        
      end
      
      sss.subspec 'Model' do |ssss|
        ssss.source_files = 'MKLoRaWAN-AI/Classes/Functions/PeriodicTimingPage/Model/**'
        
        ssss.dependency 'MKLoRaWAN-AI/Functions/ScanTimePointModel'
      end
      
    end
    
    ss.subspec 'ScanAlwaysPage' do |sss|
      sss.subspec 'Controller' do |ssss|
        ssss.source_files = 'MKLoRaWAN-AI/Classes/Functions/ScanAlwaysPage/Controller/**'
        
        ssss.dependency 'MKLoRaWAN-AI/Functions/ScanAlwaysPage/Model'
                
      end
      
      sss.subspec 'Model' do |ssss|
        ssss.source_files = 'MKLoRaWAN-AI/Classes/Functions/ScanAlwaysPage/Model/**'
      end
      
    end
    
    ss.subspec 'ScanPage' do |sss|
      sss.subspec 'Controller' do |ssss|
        ssss.source_files = 'MKLoRaWAN-AI/Classes/Functions/ScanPage/Controller/**'
        
        ssss.dependency 'MKLoRaWAN-AI/Functions/ScanPage/Model'
        ssss.dependency 'MKLoRaWAN-AI/Functions/ScanPage/View'
        
        ssss.dependency 'MKLoRaWAN-AI/Functions/TabBarPage/Controller'
      end
      
      sss.subspec 'Model' do |ssss|
        ssss.source_files = 'MKLoRaWAN-AI/Classes/Functions/ScanPage/Model/**'
      end
      
      sss.subspec 'View' do |ssss|
        ssss.source_files = 'MKLoRaWAN-AI/Classes/Functions/ScanPage/View/**'
        ssss.dependency 'MKLoRaWAN-AI/Functions/ScanPage/Model'
      end
    end
    
    ss.subspec 'ScanReportPage' do |sss|
      sss.subspec 'Controller' do |ssss|
        ssss.source_files = 'MKLoRaWAN-AI/Classes/Functions/ScanReportPage/Controller/**'
        
        ssss.dependency 'MKLoRaWAN-AI/Functions/ScanReportPage/Model'
        
        ssss.dependency 'MKLoRaWAN-AI/Functions/TimingImmediatelyPage/Controller'
        ssss.dependency 'MKLoRaWAN-AI/Functions/PeriodicImmediatelyPage/Controller'
        
        ssss.dependency 'MKLoRaWAN-AI/Functions/ScanAlwaysPage/Controller'
        ssss.dependency 'MKLoRaWAN-AI/Functions/PeriodicScanPage/Controller'
        
        ssss.dependency 'MKLoRaWAN-AI/Functions/ScanTimingPage/Controller'
        ssss.dependency 'MKLoRaWAN-AI/Functions/TimingReportPage/Controller'
        
        ssss.dependency 'MKLoRaWAN-AI/Functions/PeriodicTimingPage/Controller'
        
      end
      
      sss.subspec 'Model' do |ssss|
        ssss.source_files = 'MKLoRaWAN-AI/Classes/Functions/ScanReportPage/Model/**'
      end
      
    end
    
    ss.subspec 'ScanTimingPage' do |sss|
      sss.subspec 'Controller' do |ssss|
        ssss.source_files = 'MKLoRaWAN-AI/Classes/Functions/ScanTimingPage/Controller/**'
        
        ssss.dependency 'MKLoRaWAN-AI/Functions/ScanTimingPage/Model'
        
        ssss.dependency 'MKLoRaWAN-AI/Functions/ScanTimePointModel'
        
      end
      
      sss.subspec 'Model' do |ssss|
        ssss.source_files = 'MKLoRaWAN-AI/Classes/Functions/ScanTimingPage/Model/**'
        
        ssss.dependency 'MKLoRaWAN-AI/Functions/ScanTimePointModel'
      end
      
    end
    
    ss.subspec 'SelftestPage' do |sss|
      sss.subspec 'Controller' do |ssss|
        ssss.source_files = 'MKLoRaWAN-AI/Classes/Functions/SelftestPage/Controller/**'
        
        ssss.dependency 'MKLoRaWAN-AI/Functions/SelftestPage/View'
        ssss.dependency 'MKLoRaWAN-AI/Functions/SelftestPage/Model'
      end
      
      sss.subspec 'View' do |ssss|
        ssss.source_files = 'MKLoRaWAN-AI/Classes/Functions/SelftestPage/View/**'
      end
      
      sss.subspec 'Model' do |ssss|
        ssss.source_files = 'MKLoRaWAN-AI/Classes/Functions/SelftestPage/Model/**'
      end
    end
    
    ss.subspec 'SynDataPage' do |sss|
      sss.subspec 'Controller' do |ssss|
        ssss.source_files = 'MKLoRaWAN-AI/Classes/Functions/SynDataPage/Controller/**'
        
        ssss.dependency 'MKLoRaWAN-AI/Functions/SynDataPage/View'
      end
      
      sss.subspec 'View' do |ssss|
        ssss.source_files = 'MKLoRaWAN-AI/Classes/Functions/SynDataPage/View/**'
      end
    end
    
    ss.subspec 'TabBarPage' do |sss|
      sss.subspec 'Controller' do |ssss|
        ssss.source_files = 'MKLoRaWAN-AI/Classes/Functions/TabBarPage/Controller/**'
        
        ssss.dependency 'MKLoRaWAN-AI/Functions/LoRaPage/Controller'
        ssss.dependency 'MKLoRaWAN-AI/Functions/BleGatewaySettingsPage/Controller'
        ssss.dependency 'MKLoRaWAN-AI/Functions/GeneralPage/Controller'
        ssss.dependency 'MKLoRaWAN-AI/Functions/DeviceSettingsPage/Controller'
      end
    end
    
    ss.subspec 'GpsFixSettingsPage' do |sss|
      sss.subspec 'Controller' do |ssss|
        ssss.source_files = 'MKLoRaWAN-AI/Classes/Functions/GpsFixSettingsPage/Controller/**'
        
        ssss.dependency 'MKLoRaWAN-AI/Functions/GpsFixSettingsPage/Model'
        
        ssss.dependency 'MKLoRaWAN-AI/Functions/PeriodicReportSettingPage'
        ssss.dependency 'MKLoRaWAN-AI/Functions/MotionReportSettingPage'
        ssss.dependency 'MKLoRaWAN-AI/Functions/TimingReportSettingPage'
        
      end
      
      sss.subspec 'Model' do |ssss|
        ssss.source_files = 'MKLoRaWAN-AI/Classes/Functions/GpsFixSettingsPage/Model/**'
      end
      
    end
    
    ss.subspec 'THSettingsPage' do |sss|
      sss.subspec 'Controller' do |ssss|
        ssss.source_files = 'MKLoRaWAN-AI/Classes/Functions/THSettingsPage/Controller/**'
        
        ssss.dependency 'MKLoRaWAN-AI/Functions/THSettingsPage/Model'
        
      end
      
      sss.subspec 'Model' do |ssss|
        ssss.source_files = 'MKLoRaWAN-AI/Classes/Functions/THSettingsPage/Model/**'
      end
      
    end
    
    ss.subspec 'TimingImmediatelyPage' do |sss|
      sss.subspec 'Controller' do |ssss|
        ssss.source_files = 'MKLoRaWAN-AI/Classes/Functions/TimingImmediatelyPage/Controller/**'
        
        ssss.dependency 'MKLoRaWAN-AI/Functions/TimingImmediatelyPage/Model'
        
        ssss.dependency 'MKLoRaWAN-AI/Functions/ScanTimePointModel'
        
      end
      
      sss.subspec 'Model' do |ssss|
        ssss.source_files = 'MKLoRaWAN-AI/Classes/Functions/TimingImmediatelyPage/Model/**'
        
        ssss.dependency 'MKLoRaWAN-AI/Functions/ScanTimePointModel'
      end
      
    end
    
    ss.subspec 'TimingReportPage' do |sss|
      sss.subspec 'Controller' do |ssss|
        ssss.source_files = 'MKLoRaWAN-AI/Classes/Functions/TimingReportPage/Controller/**'
        
        ssss.dependency 'MKLoRaWAN-AI/Functions/TimingReportPage/Model'
        
        ssss.dependency 'MKLoRaWAN-AI/Functions/ScanTimePointModel'
        
      end
      
      sss.subspec 'Model' do |ssss|
        ssss.source_files = 'MKLoRaWAN-AI/Classes/Functions/TimingReportPage/Model/**'
        
        ssss.dependency 'MKLoRaWAN-AI/Functions/ScanTimePointModel'
      end
      
    end
    
    ss.subspec 'TimingReportSettingPage' do |sss|
      sss.subspec 'Controller' do |ssss|
        ssss.source_files = 'MKLoRaWAN-AI/Classes/Functions/TimingReportSettingPage/Controller/**'
        
        ssss.dependency 'MKLoRaWAN-AI/Functions/TimingReportSettingPage/Model'
        ssss.dependency 'MKLoRaWAN-AI/Functions/TimingReportSettingPage/View'
        
      end
      
      sss.subspec 'Model' do |ssss|
        ssss.source_files = 'MKLoRaWAN-AI/Classes/Functions/TimingReportSettingPage/Model/**'
      end
      
      sss.subspec 'View' do |ssss|
        ssss.source_files = 'MKLoRaWAN-AI/Classes/Functions/TimingReportSettingPage/View/**'
      end
      
    end
    
    ss.subspec 'UpdatePage' do |sss|
      sss.subspec 'Controller' do |ssss|
        ssss.source_files = 'MKLoRaWAN-AI/Classes/Functions/UpdatePage/Controller/**'
        
        ssss.dependency 'MKLoRaWAN-AI/Functions/UpdatePage/Model'
        
      end
      
      sss.subspec 'Model' do |ssss|
        ssss.source_files = 'MKLoRaWAN-AI/Classes/Functions/UpdatePage/Model/**'
      end
    end
    
    ss.dependency 'MKLoRaWAN-AI/SDK'
    ss.dependency 'MKLoRaWAN-AI/DatabaseManager'
    ss.dependency 'MKLoRaWAN-AI/CTMediator'
    ss.dependency 'MKLoRaWAN-AI/ConnectModule'
    ss.dependency 'MKLoRaWAN-AI/Expand'
    
    ss.dependency 'MKBaseModuleLibrary'
    ss.dependency 'MKCustomUIModule'
    ss.dependency 'MKFilterPagesModule'
    
    
    ss.dependency 'HHTransition'
    ss.dependency 'MLInputDodger'
    ss.dependency 'iOSDFULibrary',    '4.13.0'
    
  end

end

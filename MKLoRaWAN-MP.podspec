Pod::Spec.new do |s|
  s.name             = 'MKLoRaWAN-MP'
  s.version          = '1.0.4'
  s.summary          = 'A short description of MKLoRaWAN-MP.'
  s.description      = <<-DESC
TODO: Add long description of the pod here.
                       DESC
  s.homepage         = 'https://github.com/MKLoRa/MKLoRa-LW005-MP-iOS'
  s.license          = { :type => 'MIT', :file => 'LICENSE' }
  s.author           = { 'aadyx2007@163.com' => 'aadyx2007@163.com' }
  s.source           = { :git => 'https://github.com/MKLoRa/MKLoRa-LW005-MP-iOS.git', :tag => s.version.to_s }
  s.ios.deployment_target = '18.0'
  
  # ========== 资源文件 ==========
  s.resource_bundles = {
    'MKLoRaWAN-MP' => ['MKLoRaWAN-MP/Assets/*.png']
  }
  
  # ========== CTMediator 路由层 ==========
  s.subspec 'CTMediator' do |ss|
    ss.source_files = 'MKLoRaWAN-MP/Classes/CTMediator/**/*.{h,m}'
    ss.dependency 'MKBaseModuleLibrary'
    ss.dependency 'CTMediator'
  end
  
  # ========== SDK 层 ==========
  s.subspec 'SDK' do |ss|
    ss.source_files = 'MKLoRaWAN-MP/Classes/SDK/**/*.{h,m}'
    ss.dependency 'MKBaseBleModule'
  end
  
  # ========== Target 层 ==========
  s.subspec 'Target' do |ss|
    ss.source_files = 'MKLoRaWAN-MP/Classes/Target/**/*.{h,m}'
    ss.dependency 'MKLoRaWAN-MP/Functions'
  end
  
  # ========== 连接模块 ==========
  s.subspec 'ConnectModule' do |ss|
    ss.source_files = 'MKLoRaWAN-MP/Classes/ConnectModule/**/*.{h,m}'
    ss.dependency 'MKLoRaWAN-MP/SDK'
    ss.dependency 'MKBaseModuleLibrary'
  end
  
  # ========== 扩展工具层 ==========
  s.subspec 'Expand' do |ss|
    ss.source_files = 'MKLoRaWAN-MP/Classes/Expand/**/*.{h,m}'
    ss.dependency 'MKBaseModuleLibrary'
    ss.dependency 'MKCustomUIModule'
  end
  
  # ========== 登录管理 ==========
  s.subspec 'LoginManager' do |ss|
    ss.source_files = 'MKLoRaWAN-MP/Classes/LoginManager/**/*.{h,m}'
    ss.dependency 'MKIotCloudManager'
  end
  
  # ========== 完整功能层（包含所有页面）==========
  s.subspec 'Functions' do |ss|
    ss.source_files = 'MKLoRaWAN-MP/Classes/Functions/**/*.{h,m}'
    
    # 模块内依赖
    ss.dependency 'MKLoRaWAN-MP/SDK'
    ss.dependency 'MKLoRaWAN-MP/CTMediator'
    ss.dependency 'MKLoRaWAN-MP/ConnectModule'
    ss.dependency 'MKLoRaWAN-MP/Expand'
    ss.dependency 'MKLoRaWAN-MP/LoginManager'
    
    # 公共依赖
    ss.dependency 'MKBaseModuleLibrary'
    ss.dependency 'MKCustomUIModule'
    ss.dependency 'HHTransition'
    ss.dependency 'MLInputDodger'
    ss.dependency 'iOSDFULibrary', '4.13.0'
  end
  
end

Pod::Spec.new do |s|
  s.name         = "OSETCoreToBidAdapter-YJB"
  s.module_name  = "OSETCoreToBidAdapter"
  s.version      = "7.0.3.3"
  s.summary      = "OSET iOS 广告聚合适配器"
  s.description  = <<-DESC
                    OSETSDK 是一个专业的广告聚合SDK，提供高效的广告展示和收益优化功能。
                    DESC
  s.homepage     = "https://github.com/OSETSDK/OSETCoreToBidAdapter-YJB"
  s.license      = { :type => "MIT", :file => "LICENSE" }
  s.author       = { 'shenshi' => 'yaohaofei@shenshiads.com' }

  # 设置最低支持版本
  s.ios.deployment_target = '12.0'
  s.static_framework = true
  # 源文件配置
  s.source       = {
    :git => 'https://github.com/OSETSDK/OSETCoreToBidAdapter-YJB.git',
    :tag => s.version.to_s
  }
  s.prepare_command = <<-'CMD'
    set -eu
    printf '%s  %s\n' '103b2c18fc3bea9857924426528a083bc0fb1adae6662cf739bcd39dbdde908f' 'OSETCoreToBidAdapter-YJB-7.0.3.3.zip' | shasum -a 256 -c -
    unzip -oq 'OSETCoreToBidAdapter-YJB-7.0.3.3.zip'
  CMD
  # 主框架文件
  # 检查 OSETToBidAdapter.podspec 关键字段
  s.source_files = 'OSETCoreToBidAdapter/**/*.{h,m}'
  # 系统框架依赖
  s.frameworks = "Foundation", "UIKit", "AdSupport", "CoreTelephony", "StoreKit", "SystemConfiguration"

  # 资源文件

  # Swift版本设置
  s.swift_version = '5.0'

  # ================= 第三方依赖库 =================

  s.dependency 'OSETSDK-YJB'
  s.dependency 'ToBid-iOS','>5.0.0'
end

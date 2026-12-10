Pod::Spec.new do |s|
  s.name             = 'YonyowSDKSwift'
  s.version          = '10.3.2'
  s.summary          = 'Yonyow Game SDK Swift Extensions for iOS'
  s.description      = <<-DESC
YonyowSDKSwift provides modern Swift-only features for YonyowSDK.
Currently includes StoreKit 2 payment support for iOS 15+.
Requires YonyowSDK as base framework.

Features:
- StoreKit 2 payment (iOS 15.0+)
- Modern Swift async/await API
- Automatic JWS receipt verification
- Seamless integration with YonyowSDK

Integration:
1. Add YonyowSDK to your Podfile (required)
2. Add YonyowSDKSwift to your Podfile (optional, for StoreKit 2)
3. Run 'pod install'

The SDK will automatically detect if YonyowSDKSwift is integrated
and use StoreKit 2 on iOS 15+ devices when available.
  DESC

  s.homepage         = 'https://www.yonyow.com'
  s.license          = { :type => 'MIT', :text => 'Copyright © 2026 Yonyow Tech. All rights reserved.' }
  s.author           = { 'Yonyow Tech' => 'support@yonyow.com' }

  # Source: Nexus HTTP 仓库（publish-swift.sh 会自动更新 version / url / sha256）
  s.source           = {
    :http => 'http://nexus.yonyow.com/repository/yonyowsdk-raw/YonyowSDKSwift/10.3.2/YonyowSDKSwift.xcframework.zip',
    :type => :zip,
    :sha256 => '5a5b1aa287c06df6ca83d6696633cb5a98776868807a812bbe17545eb11c98a9'
  }

  # Framework
  s.ios.vendored_frameworks = 'YonyowSDKSwift.xcframework'

  # Platform: iOS 15.0+ (StoreKit 2 requirement)
  s.platform         = :ios, '15.0'
  s.swift_version    = '5.0'

  # 依赖主 SDK（CocoaPods 会自动处理版本兼容性）
  # 约束与主 SDK 的最低系统保持一致：10.3.0 起主 SDK 最低 iOS 15，
  # 而 10.1/10.2 仍声明 iOS 13，混装会出现「Swift 模块要求 15、主 SDK 声明 13」的矛盾。
  s.dependency 'YonyowSDK', '~> 10.3'

  # 系统框架
  s.frameworks       = 'UIKit', 'Foundation', 'StoreKit'

  # 弱链接（StoreKit 2 在 iOS 15+ 才可用）
  s.weak_frameworks = 'StoreKit'
end

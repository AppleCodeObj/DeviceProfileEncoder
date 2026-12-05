Pod::Spec.new do |s|
  s.name = 'DeviceProfileEncoder'
  s.version = '1.0.0'
  s.summary = 'Device profile and JSON payload encoding.'
  s.homepage = 'https://github.com/AppleCodeObj/DeviceProfileEncoder'
  s.authors = { 'SDK Maintainers' => 'sdk@example.com' }
  s.license = { :type => 'Proprietary' }
  s.source = { :git => 'https://github.com/AppleCodeObj/DeviceProfileEncoder.git', :tag => s.version.to_s }
  s.ios.deployment_target = '16.0'
  s.swift_version = '5.9'
  s.static_framework = true
  s.source_files = 'Sources/DeviceProfileEncoder/**/*.swift'
end

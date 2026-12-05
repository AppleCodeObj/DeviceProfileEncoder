// swift-tools-version: 5.9
import PackageDescription
let package = Package(
    name: "DeviceProfileEncoder",
    platforms: [.iOS(.v16)],
    products: [.library(name: "DeviceProfileEncoder", type: .static, targets: ["DeviceProfileEncoder"])],
    dependencies: [.package(url: "https://github.com/AppleCodeObj/ProtocolTokenGenerator.git", from: "1.0.1")],
    targets: [.target(name: "DeviceProfileEncoder", dependencies: [.product(name: "ProtocolTokenGenerator", package: "ProtocolTokenGenerator")])]
)

// swift-tools-version:5.7
import PackageDescription

let package = Package(
    name: "OTPField",
    platforms: [
        .iOS(.v15),
        .macOS(.v12)
    ],
    products: [
        .library(name: "OTPField", targets: ["OTPField"])
    ],
    targets: [
        .target(name: "OTPField"),
        .testTarget(name: "OTPFieldTests", dependencies: ["OTPField"])
    ]
)

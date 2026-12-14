// swift-tools-version:5.9
import PackageDescription

let package = Package(
    name: "WindMillMSAdAdapter",
    platforms: [.iOS("12.0")],
    products: [
        .library(name: "MSAdAdapter", targets: ["MSAdAdapterSupport"])
    ],
    dependencies: [
        .package(url: "https://github.com/sigmob-sdk/WindMillSDK-RC-spm.git", exact: "5.12.0"),
        .package(url: "https://git.adxdata.com/meishu/MSMobAdSDK-SPM.git", exact: "2.7.28-release.0")
    ],
    targets: [
        .binaryTarget(name: "WindMillMSAdAdapter", url: "https://sdkres.sigmob.cn/ToBid/ios/spm/rc/sha256/435dc3696ced44a447a1e4e867316dbe96b2833935eeb1a7557f4c6b018378aa/WindMillMSAdAdapter.xcframework.zip", checksum: "435dc3696ced44a447a1e4e867316dbe96b2833935eeb1a7557f4c6b018378aa"),
        .target(name: "MSAdAdapterSupport", dependencies: [
            .target(name: "WindMillMSAdAdapter"),
            .product(name: "ToBidSDK", package: "windmillsdk-rc-spm"),
            .product(name: "MSMobAdSDK", package: "msmobadsdk-spm")
        ])
    ]
)

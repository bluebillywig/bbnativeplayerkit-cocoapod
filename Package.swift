// swift-tools-version:5.8
import PackageDescription

// Google Cast 4.8.1 and later uses no Bluetooth and Google ships no separate no-bluetooth build,
// so both products use this one binary. The zip's Info.plist says 4.8.3; the checksum identifies 4.8.6.
let googleCastSdkUrl = "https://dl.google.com/dl/chromecast/sdk/ios/GoogleCastSDK-ios-4.8.6_dynamic.zip"
let googleCastSdkChecksum = "55f6c21291a1315c68063f07e7d76225564bff70f2fd38caad135c71d66eb310"

let package = Package(
    name: "BlueBillywigNativePlayerKit-iOS",
    platforms: [ .iOS(.v16) ],
    products: [
        .library(name: "BlueBillywigNativePlayerKit-iOS", targets: ["BBNativePlayerKitTargets"]),
        // Link ONE of the two products. Since 8.66 they are identical; -NoBluetooth stays for apps that adopted it in 8.63-8.65.
        .library(name: "BlueBillywigNativePlayerKit-iOS-NoBluetooth", targets: ["BBNativePlayerKitTargetsNoBluetooth"])
    ],
    dependencies: [
        .package(url: "https://github.com/bluebillywig/bbnativeshared-cocoapod", exact: "8.65.1"),
        .package(url: "https://github.com/googleads/swift-package-manager-google-interactive-media-ads-ios", exact: "3.34.1"),
        .package(url: "https://github.com/googleads/swift-package-manager-google-user-messaging-platform", "2.1.0"..<"4.0.0")
    ],
    targets: [
        .binaryTarget(
            name: "google-cast-sdk-ios",
            url: googleCastSdkUrl,
            checksum: googleCastSdkChecksum
        ),
        .binaryTarget(
            name: "BBNativePlayerKit",
            path: "BBNativePlayerKit.xcframework"
        ),
        .target(
            name: "BBNativePlayerKitTargets",
            dependencies: [
                .product(name: "BlueBillywigNativeShared-iOS", package: "bbnativeshared-cocoapod"),
                .product(name: "GoogleInteractiveMediaAds", package: "swift-package-manager-google-interactive-media-ads-ios"),
                .product(name: "GoogleUserMessagingPlatform", package: "swift-package-manager-google-user-messaging-platform"),
                .target(name: "google-cast-sdk-ios"),
                .target(name: "BBNativePlayerKit")
            ]
        ),
        .target(
            name: "BBNativePlayerKitTargetsNoBluetooth",
            dependencies: [
                .product(name: "BlueBillywigNativeShared-iOS", package: "bbnativeshared-cocoapod"),
                .product(name: "GoogleInteractiveMediaAds", package: "swift-package-manager-google-interactive-media-ads-ios"),
                .product(name: "GoogleUserMessagingPlatform", package: "swift-package-manager-google-user-messaging-platform"),
                .target(name: "google-cast-sdk-ios"),
                .target(name: "BBNativePlayerKit")
            ]
        )
    ]
)

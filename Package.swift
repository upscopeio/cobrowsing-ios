// swift-tools-version: 5.9
import PackageDescription

let package = Package(
    name: "UpscopeSDK",
    platforms: [.iOS(.v14)],
    products: [
        .library(
            name: "UpscopeSDK",
            targets: ["UpscopeSDK"]
        ),
        // Add this product to a Broadcast Upload Extension target for
        // full-screen sharing; subclass UpscopeSampleHandler.
        .library(
            name: "UpscopeBroadcastExtension",
            targets: ["UpscopeBroadcastExtension"]
        ),
    ],
    targets: [
        .binaryTarget(
            name: "UpscopeSDK",
            url: "https://github.com/upscopeio/cobrowsing-ios/releases/download/v2026.12.0/UpscopeSDK-2026.12.0.xcframework.zip",
            checksum: "804a7d3541294002d7d7957f220d8ddf2c0f91be76c4b5f10c8a21bcbb1d5d29"
        ),
        .binaryTarget(
            name: "UpscopeBroadcastExtension",
            url: "https://github.com/upscopeio/cobrowsing-ios/releases/download/v2026.12.0/UpscopeBroadcastExtension-2026.12.0.xcframework.zip",
            checksum: "47f98fbe62a9dd7fb64f18eb8b63a2a0335c84e1e4c23500910a93e3a732f70f"
        )
    ]
)

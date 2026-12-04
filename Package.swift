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
            url: "https://github.com/upscopeio/cobrowsing-ios/releases/download/v2026.10.0/UpscopeSDK-2026.10.0.xcframework.zip",
            checksum: "3a311a8574a9f4bb3c31e9fb78ad197b77d89dcad544485e11bad8b7e8cf24ce"
        ),
        .binaryTarget(
            name: "UpscopeBroadcastExtension",
            url: "https://github.com/upscopeio/cobrowsing-ios/releases/download/v2026.10.0/UpscopeBroadcastExtension-2026.10.0.xcframework.zip",
            checksum: "bd6bd883e28ec442fb454e7e53f12ae417cff46037c43c02952ac1d5f28db871"
        )
    ]
)

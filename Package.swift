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
            url: "https://github.com/upscopeio/cobrowsing-ios/releases/download/v2026.12.1/UpscopeSDK-2026.12.1.xcframework.zip",
            checksum: "c41b9f211a6857b99a87ad4676e64b5e3c4a2ca83ca28ce6590bb0a142a2b455"
        ),
        .binaryTarget(
            name: "UpscopeBroadcastExtension",
            url: "https://github.com/upscopeio/cobrowsing-ios/releases/download/v2026.12.1/UpscopeBroadcastExtension-2026.12.1.xcframework.zip",
            checksum: "8a17b41cafe291747d7acc5d4dcbfe95fa0de7b575a30c21b0dc30c90b828dd7"
        )
    ]
)

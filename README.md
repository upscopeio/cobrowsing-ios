# Upscope iOS SDK

## Requirements

- iOS 14.0+
- Swift 5.9+
- Xcode 15.0+

## Installation

### Swift Package Manager (recommended)

Add the following to your `Package.swift`:
```swift
dependencies: [
    .package(url: "https://github.com/upscopeio/cobrowsing-ios.git", from: "2026.12.1"),
]
```

Or in Xcode: File > Add Package Dependencies > enter `https://github.com/upscopeio/cobrowsing-ios`

### CocoaPods

CocoaPods Trunk is read-only, so point your `Podfile` at the release's podspec:
```ruby
pod 'UpscopeSDK', :podspec => 'https://raw.githubusercontent.com/upscopeio/cobrowsing-ios/v2026.12.1/UpscopeSDK.podspec'
```

Then run `pod install`.

### Manual Installation

Download the XCFramework from the [latest release](https://github.com/upscopeio/cobrowsing-ios/releases/latest) and drag it into your Xcode project.

## Broadcast Extension (full-screen sharing)

Full-screen sharing streams the entire screen (not just your app) via a ReplayKit
Broadcast Upload Extension. The extension links a separate, lean module —
`UpscopeBroadcastExtension` — so your app binary never pulls in the ReplayKit
writer code.

**1. Add a Broadcast Upload Extension target** to your app (File > New > Target >
Broadcast Upload Extension), then add the dependency to *that target only*:

Swift Package Manager — add the `UpscopeBroadcastExtension` product to the
extension target.

CocoaPods:
```ruby
target 'MyBroadcastExtension' do
  pod 'UpscopeSDK/BroadcastExtension', :podspec => 'https://raw.githubusercontent.com/upscopeio/cobrowsing-ios/v2026.12.1/UpscopeSDK.podspec'
end
```

**2. Share an App Group** between your app and the extension (Signing &
Capabilities > App Groups), then add the group id to the **extension's**
`Info.plist`:
```xml
<key>UpscopeAppGroupId</key>
<string>group.your.app.group</string>
```

**3. Subclass `UpscopeSampleHandler`** in the extension's generated
`SampleHandler.swift` — the base class handles frame capture and IPC. The
published SDK ships `UpscopeBroadcastExtension` as its own module (a separate
xcframework) for both Swift Package Manager and CocoaPods, so the import is the
same either way:
```swift
import UpscopeBroadcastExtension

class SampleHandler: UpscopeSampleHandler {}
```

**4. Point the app at the extension.** Add the same App Group id plus the
extension's bundle identifier to your **app's** `Info.plist`:
```xml
<key>UpscopeAppGroupId</key>
<string>group.your.app.group</string>
<key>UpscopeBroadcastExtensionBundleId</key>
<string>your.app.BroadcastExtension</string>
```
No code changes needed — the SDK picks these up automatically.

## Quick Start

```swift
import UpscopeSDK

// In your AppDelegate or early in app lifecycle
let config = UpscopeConfiguration(apiKey: "your-api-key")
try Upscope.shared.initialize(with: config)

// Set visitor identification
Upscope.shared.uniqueId = "user-123"
Upscope.shared.callName = "John Doe"

// Register delegate for events
Upscope.shared.delegate = self
```

## Privacy manifest

Both frameworks ship a `PrivacyInfo.xcprivacy` at the framework root. The SDK does not track users and contacts no tracking domains.

Required-reason APIs declared by `UpscopeSDK`:

| API category | Reason | Use |
|---|---|---|
| User defaults | `CA92.1` | Remembers the server region the SDK connected to |
| System boot time | `35F9.1` | Timestamps remote-input touches and spaces out retries |

Data declared as collected by `UpscopeSDK`. Every entry is linked to the user, is not used for tracking, and is collected for app functionality:

| Data type | What it is |
|---|---|
| Device ID | `identifierForVendor`, attached to the SDK's diagnostic logs |
| Other diagnostic data | The SDK's diagnostic logs |
| User ID | The `uniqueId` and `identities` your app passes to the SDK |
| Name | The `callName` your app passes to the SDK |
| Other user content | Screen frames shared during a session, stored only when session recording is enabled for your team |

`UpscopeBroadcastExtension` declares no API access and no collected data.

Reflect the collected data above in your app's App Store privacy details.

## Documentation

For full documentation, visit [userview.com/docs/sdk/ios](https://userview.com/docs/sdk/ios).

## License

Proprietary. See your agreement with Upscope for details.

// swift-tools-version: 6.0
import PackageDescription

let package = Package(
    name: "NativeView",
    platforms: [.iOS(.v16), .macOS(.v13)],
    products: [
        .library(name: "CNvAbi", targets: ["CNvAbi"]),
        .library(name: "NativeViewHost", targets: ["NativeViewHost"]),
        .library(name: "NativeViewHostAbi", targets: ["NativeViewHostAbi"]),
        .library(name: "NativeViewAppleCore", targets: ["NativeViewAppleCore"]),
        .library(name: "NativeViewSwiftUI", targets: ["NativeViewSwiftUI"]),
        .library(name: "NativeViewAppSceneApple", targets: ["NativeViewAppSceneApple"]),
        .library(name: "NativeViewAppleImageCore", targets: ["NativeViewAppleImageCore"]),
        .library(name: "NativeViewCameraApple", targets: ["NativeViewCameraApple"]),
        .library(name: "NativeViewCameraAppleCore", targets: ["NativeViewCameraAppleCore"]),
        .library(name: "NativeViewChartsApple", targets: ["NativeViewChartsApple"]),
        .library(name: "NativeViewClipboardApple", targets: ["NativeViewClipboardApple"]),
        .library(name: "NativeViewDateTextApple", targets: ["NativeViewDateTextApple"]),
        .library(name: "NativeViewDesktopMenuApple", targets: ["NativeViewDesktopMenuApple"]),
        .library(name: "NativeViewFilesystemApple", targets: ["NativeViewFilesystemApple"]),
        .library(name: "NativeViewGaugeApple", targets: ["NativeViewGaugeApple"]),
        .library(name: "NativeViewHapticsApple", targets: ["NativeViewHapticsApple"]),
        .library(name: "NativeViewImageApple", targets: ["NativeViewImageApple"]),
        .library(name: "NativeViewImageSwiftUI", targets: ["NativeViewImageSwiftUI"]),
        .library(name: "NativeViewLinkingApple", targets: ["NativeViewLinkingApple"]),
        .library(name: "NativeViewLinkingTables", targets: ["NativeViewLinkingTables"]),
        .library(name: "NativeViewMediaFit", targets: ["NativeViewMediaFit"]),
        .library(name: "NativeViewProgressApple", targets: ["NativeViewProgressApple"]),
        .library(name: "NativeViewSecureStoreApple", targets: ["NativeViewSecureStoreApple"]),
        .library(name: "NativeViewSvgApple", targets: ["NativeViewSvgApple"]),
        .library(name: "NativeViewSvgAppleCore", targets: ["NativeViewSvgAppleCore"]),
        .library(name: "NativeViewSvgSwiftUI", targets: ["NativeViewSvgSwiftUI"]),
        .library(name: "NativeViewSystemEnvApple", targets: ["NativeViewSystemEnvApple"]),
        .library(name: "NativeViewTextInputApple", targets: ["NativeViewTextInputApple"]),
        .library(name: "NativeViewTextInputSwiftUI", targets: ["NativeViewTextInputSwiftUI"]),
        .library(name: "NativeViewToggleApple", targets: ["NativeViewToggleApple"]),
        .library(name: "NativeViewWidgetsHostApple", targets: ["NativeViewWidgetsHostApple"]),
        .library(name: "NativeViewWidgetsProviderApple", targets: ["NativeViewWidgetsProviderApple"]),
        .library(name: "NativeViewStandardSwift", targets: ["NativeViewStandardSwift"]),
    ],
    targets: [
        .binaryTarget(
            name: "NvRuntime",
            url: "https://github.com/nativeview/nativeview/releases/download/v0.1.0-rc.1/NvRuntime.xcframework.zip",
            checksum: "30dd58001e3ee2f46290a3fd7663e8032d1038f0c79e267e8d8eb84d44ab732d"
        ),
        .target(
            name: "CNvAbi",
            path: "Sources/CNvAbi",
            publicHeadersPath: "include"
        ),
        .target(
            name: "NativeViewHost",
            path: "Sources/NativeViewHost"
        ),
        .target(
            name: "NativeViewHostAbi",
            dependencies: ["NativeViewHost", "CNvAbi", "NvRuntime"],
            path: "Sources/NativeViewHostAbi"
        ),
        .target(
            name: "NativeViewAppleCore",
            dependencies: ["CNvAbi"],
            path: "Sources/NativeViewAppleCore",
            publicHeadersPath: "include",
            linkerSettings: [
                .linkedFramework("Foundation"),
                .linkedFramework("CoreGraphics"),
                .linkedFramework("CoreText"),
                .linkedFramework("AppKit", .when(platforms: [.macOS])),
                .linkedFramework("UIKit", .when(platforms: [.iOS])),
            ]
        ),
        .target(
            name: "NativeViewSwiftUI",
            dependencies: [
                "NativeViewAppleCore",
                "CNvAbi",
                "NativeViewHost",
                "NativeViewHostAbi",
            ],
            path: "Sources/NativeViewSwiftUI",
            swiftSettings: [.swiftLanguageMode(.v5)]
        ),
        .target(
            name: "NativeViewLinkingTables",
            dependencies: ["NativeViewHost"],
            path: "Sources/NativeViewLinkingTables"
        ),
        .target(
            name: "AppSceneHybridAbi",
            dependencies: ["CNvAbi"],
            path: "Sources/AppSceneHybridAbi",
            publicHeadersPath: "include"
        ),
        .target(
            name: "NativeViewAppSceneAppleCore",
            path: "Sources/NativeViewAppSceneAppleCore",
            linkerSettings: [
                .linkedFramework("Foundation"),
                .linkedFramework("AppKit", .when(platforms: [.macOS])),
                .linkedFramework("QuartzCore", .when(platforms: [.macOS])),
            ]
        ),
        .target(
            name: "NativeViewAppSceneApple",
            dependencies: [
                "AppSceneHybridAbi",
                "NativeViewAppSceneAppleCore",
                "CNvAbi",
                "NativeViewHost",
                "NativeViewHostAbi",
            ],
            path: "Sources/NativeViewAppSceneApple"
        ),
        .target(
            name: "CameraHybridAbi",
            dependencies: ["CNvAbi"],
            path: "Sources/CameraHybridAbi",
            publicHeadersPath: "include"
        ),
        .target(
            name: "NativeViewCameraAppleCore",
            dependencies: ["CameraHybridAbi", "CNvAbi"],
            path: "Sources/NativeViewCameraAppleCore",
            linkerSettings: [
                .linkedFramework("Foundation"),
                .linkedFramework("AVFoundation"),
                .linkedFramework("CoreMedia"),
                .linkedFramework("CoreVideo"),
                .linkedFramework("ImageIO"),
                .linkedFramework("QuartzCore"),
                .linkedFramework("VideoToolbox"),
                .linkedFramework("AppKit", .when(platforms: [.macOS])),
                .linkedFramework("UIKit", .when(platforms: [.iOS])),
            ]
        ),
        .target(
            name: "NativeViewCameraApple",
            dependencies: [
                "CameraHybridAbi",
                "NativeViewCameraAppleCore",
                "CNvAbi",
                "NativeViewHost",
                "NativeViewHostAbi",
            ],
            path: "Sources/NativeViewCameraApple"
        ),
        .target(
            name: "ClipboardHybridAbi",
            dependencies: ["CNvAbi"],
            path: "Sources/ClipboardHybridAbi",
            publicHeadersPath: "include"
        ),
        .target(
            name: "NativeViewClipboardAppleCore",
            path: "Sources/NativeViewClipboardAppleCore",
            linkerSettings: [
                .linkedFramework("Foundation"),
                .linkedFramework("AppKit", .when(platforms: [.macOS])),
                .linkedFramework("UIKit", .when(platforms: [.iOS])),
            ]
        ),
        .target(
            name: "NativeViewClipboardApple",
            dependencies: [
                "ClipboardHybridAbi",
                "NativeViewClipboardAppleCore",
                "CNvAbi",
                "NativeViewHost",
                "NativeViewHostAbi",
            ],
            path: "Sources/NativeViewClipboardApple"
        ),
        .target(
            name: "DesktopMenuHybridAbi",
            dependencies: ["CNvAbi"],
            path: "Sources/DesktopMenuHybridAbi",
            publicHeadersPath: "include"
        ),
        .target(
            name: "NativeViewDesktopMenuAppleCore",
            path: "Sources/NativeViewDesktopMenuAppleCore",
            linkerSettings: [
                .linkedFramework("Foundation"),
                .linkedFramework("AppKit", .when(platforms: [.macOS])),
            ]
        ),
        .target(
            name: "NativeViewDesktopMenuApple",
            dependencies: [
                "DesktopMenuHybridAbi",
                "NativeViewDesktopMenuAppleCore",
                "CNvAbi",
                "NativeViewHost",
                "NativeViewHostAbi",
            ],
            path: "Sources/NativeViewDesktopMenuApple"
        ),
        .target(
            name: "FilesystemHybridAbi",
            dependencies: ["CNvAbi"],
            path: "Sources/FilesystemHybridAbi",
            publicHeadersPath: "include"
        ),
        .target(
            name: "NativeViewFilesystemAppleCore",
            path: "Sources/NativeViewFilesystemAppleCore",
            linkerSettings: [
                .linkedFramework("Foundation"),
                .linkedFramework("UniformTypeIdentifiers"),
                .linkedFramework("AppKit", .when(platforms: [.macOS])),
                .linkedFramework("UIKit", .when(platforms: [.iOS])),
            ]
        ),
        .target(
            name: "NativeViewFilesystemApple",
            dependencies: [
                "FilesystemHybridAbi",
                "NativeViewFilesystemAppleCore",
                "CNvAbi",
                "NativeViewHost",
                "NativeViewHostAbi",
            ],
            path: "Sources/NativeViewFilesystemApple"
        ),
        .target(
            name: "HapticsHybridAbi",
            dependencies: ["CNvAbi"],
            path: "Sources/HapticsHybridAbi",
            publicHeadersPath: "include"
        ),
        .target(
            name: "NativeViewHapticsAppleCore",
            path: "Sources/NativeViewHapticsAppleCore",
            linkerSettings: [
                .linkedFramework("Foundation"),
                .linkedFramework("AppKit", .when(platforms: [.macOS])),
                .linkedFramework("UIKit", .when(platforms: [.iOS])),
            ]
        ),
        .target(
            name: "NativeViewHapticsApple",
            dependencies: [
                "HapticsHybridAbi",
                "NativeViewHapticsAppleCore",
                "CNvAbi",
                "NativeViewHost",
                "NativeViewHostAbi",
            ],
            path: "Sources/NativeViewHapticsApple"
        ),
        .target(
            name: "LinkingHybridAbi",
            dependencies: ["CNvAbi"],
            path: "Sources/LinkingHybridAbi",
            publicHeadersPath: "include"
        ),
        .target(
            name: "NativeViewLinkingAppleCore",
            path: "Sources/NativeViewLinkingAppleCore",
            linkerSettings: [
                .linkedFramework("Foundation"),
                .linkedFramework("AppKit", .when(platforms: [.macOS])),
                .linkedFramework("UIKit", .when(platforms: [.iOS])),
            ]
        ),
        .target(
            name: "NativeViewLinkingApple",
            dependencies: [
                "NativeViewLinkingTables",
                "LinkingHybridAbi",
                "NativeViewLinkingAppleCore",
                "CNvAbi",
                "NativeViewHost",
                "NativeViewHostAbi",
            ],
            path: "Sources/NativeViewLinkingApple"
        ),
        .target(
            name: "SecureStoreHybridAbi",
            dependencies: ["CNvAbi"],
            path: "Sources/SecureStoreHybridAbi",
            publicHeadersPath: "include"
        ),
        .target(
            name: "NativeViewSecureStoreAppleCore",
            path: "Sources/NativeViewSecureStoreAppleCore",
            linkerSettings: [
                .linkedFramework("Foundation"),
                .linkedFramework("CoreFoundation"),
                .linkedFramework("Security"),
            ]
        ),
        .target(
            name: "NativeViewSecureStoreApple",
            dependencies: [
                "SecureStoreHybridAbi",
                "NativeViewSecureStoreAppleCore",
                "CNvAbi",
                "NativeViewHost",
                "NativeViewHostAbi",
            ],
            path: "Sources/NativeViewSecureStoreApple"
        ),
        .target(
            name: "SystemEnvHybridAbi",
            dependencies: ["CNvAbi"],
            path: "Sources/SystemEnvHybridAbi",
            publicHeadersPath: "include"
        ),
        .target(
            name: "NativeViewSystemEnvAppleCore",
            path: "Sources/NativeViewSystemEnvAppleCore",
            linkerSettings: [
                .linkedFramework("Foundation"),
                .linkedFramework("AppKit", .when(platforms: [.macOS])),
                .linkedFramework("UIKit", .when(platforms: [.iOS])),
            ]
        ),
        .target(
            name: "NativeViewSystemEnvApple",
            dependencies: [
                "SystemEnvHybridAbi",
                "NativeViewSystemEnvAppleCore",
                "CNvAbi",
                "NativeViewHost",
                "NativeViewHostAbi",
            ],
            path: "Sources/NativeViewSystemEnvApple"
        ),
        .target(
            name: "NativeViewChartsApple",
            dependencies: ["NativeViewHost"],
            path: "Sources/NativeViewChartsApple"
        ),
        .target(
            name: "NativeViewChartsSwiftUI",
            dependencies: ["NativeViewChartsApple", "NativeViewSwiftUI", "NativeViewHost"],
            path: "Sources/NativeViewChartsSwiftUI"
        ),
        .target(
            name: "NativeViewDateTextApple",
            dependencies: ["NativeViewHost"],
            path: "Sources/NativeViewDateTextApple"
        ),
        .target(
            name: "NativeViewDateTextSwiftUI",
            dependencies: ["NativeViewDateTextApple", "NativeViewSwiftUI", "NativeViewHost"],
            path: "Sources/NativeViewDateTextSwiftUI"
        ),
        .target(
            name: "NativeViewGaugeApple",
            dependencies: ["NativeViewHost"],
            path: "Sources/NativeViewGaugeApple"
        ),
        .target(
            name: "NativeViewGaugeSwiftUI",
            dependencies: ["NativeViewGaugeApple", "NativeViewSwiftUI", "NativeViewHost"],
            path: "Sources/NativeViewGaugeSwiftUI"
        ),
        .target(
            name: "NativeViewProgressApple",
            dependencies: ["NativeViewHost"],
            path: "Sources/NativeViewProgressApple"
        ),
        .target(
            name: "NativeViewProgressSwiftUI",
            dependencies: ["NativeViewProgressApple", "NativeViewSwiftUI", "NativeViewHost"],
            path: "Sources/NativeViewProgressSwiftUI"
        ),
        .target(
            name: "NativeViewToggleApple",
            dependencies: ["NativeViewHost"],
            path: "Sources/NativeViewToggleApple"
        ),
        .target(
            name: "NativeViewToggleSwiftUI",
            dependencies: ["NativeViewToggleApple", "NativeViewSwiftUI", "NativeViewHost"],
            path: "Sources/NativeViewToggleSwiftUI"
        ),
        .target(
            name: "NativeViewSvgAppleCore",
            path: "Sources/NativeViewSvgAppleCore",
            publicHeadersPath: "include",
            linkerSettings: [
                .linkedFramework("Foundation"),
                .linkedFramework("CoreGraphics"),
            ]
        ),
        .target(
            name: "NativeViewSvgApple",
            dependencies: ["NativeViewHost"],
            path: "Sources/NativeViewSvgApple"
        ),
        .target(
            name: "NativeViewSvgSwiftUI",
            dependencies: [
                "NativeViewSvgAppleCore",
                "NativeViewSvgApple",
                "NativeViewSwiftUI",
                "NativeViewHost",
            ],
            path: "Sources/NativeViewSvgSwiftUI"
        ),
        .target(
            name: "NativeViewAdaptivePaintApple",
            dependencies: ["NativeViewHost"],
            path: "Sources/NativeViewAdaptivePaintApple"
        ),
        .target(
            name: "NativeViewMediaFit",
            path: "Sources/NativeViewMediaFit"
        ),
        .target(
            name: "NativeViewAppleImageCore",
            dependencies: ["CNvAbi"],
            path: "Sources/NativeViewAppleImageCore",
            publicHeadersPath: "include",
            linkerSettings: [
                .linkedFramework("Foundation"),
                .linkedFramework("CoreGraphics"),
                .linkedFramework("ImageIO"),
                .linkedFramework("UIKit", .when(platforms: [.iOS])),
            ]
        ),
        .target(
            name: "NativeViewImageApple",
            dependencies: ["NativeViewHost", "NativeViewMediaFit"],
            path: "Sources/NativeViewImageApple"
        ),
        .target(
            name: "NativeViewImageSwiftUI",
            dependencies: [
                "NativeViewAppleImageCore",
                "NativeViewImageApple",
                "NativeViewMediaFit",
                "NativeViewSwiftUI",
                "NativeViewHost",
                "CNvAbi",
            ],
            path: "Sources/NativeViewImageSwiftUI"
        ),
        .target(
            name: "NativeViewTextInputApple",
            dependencies: ["NativeViewHost"],
            path: "Sources/NativeViewTextInputApple"
        ),
        .target(
            name: "NativeViewTextInputSwiftUI",
            dependencies: [
                "NativeViewTextInputApple",
                "NativeViewSwiftUI",
                "NativeViewHost",
                "CNvAbi",
            ],
            path: "Sources/NativeViewTextInputSwiftUI"
        ),
        .target(
            name: "WidgetsHybridAbi",
            dependencies: ["CNvAbi"],
            path: "Sources/WidgetsHybridAbi",
            publicHeadersPath: "include"
        ),
        .target(
            name: "CNvWidgetsScene",
            dependencies: ["CNvAbi"],
            path: "Sources/CNvWidgetsScene",
            publicHeadersPath: "include"
        ),
        .target(
            name: "NativeViewWidgetsHostApple",
            dependencies: [
                "WidgetsHybridAbi",
                "CNvAbi",
                "NativeViewHost",
                "NativeViewHostAbi",
            ],
            path: "Sources/NativeViewWidgetsHostApple"
        ),
        .target(
            name: "NativeViewWidgetsProviderApple",
            dependencies: [
                "CNvWidgetsScene",
                "CNvAbi",
                "NativeViewHost",
                "NativeViewAdaptivePaintApple",
                "NativeViewLinkingTables",
                "NativeViewMediaFit",
                "NativeViewImageApple",
                "NativeViewSvgApple",
                "NativeViewGaugeApple",
                "NativeViewProgressApple",
                "NativeViewDateTextApple",
                "NativeViewToggleApple",
            ],
            path: "Sources/NativeViewWidgetsProviderApple"
        ),
        .target(
            name: "NativeViewStandardSwift",
            dependencies: [
                "NativeViewSwiftUI",
                "CNvAbi",
                "NativeViewHost",
                "NativeViewHostAbi",
                "NativeViewClipboardApple",
                "NativeViewFilesystemApple",
                "NativeViewSecureStoreApple",
                "NativeViewLinkingApple",
                "NativeViewSystemEnvApple",
                "NativeViewHapticsApple",
                "DesktopMenuHybridAbi",
                "NativeViewDesktopMenuApple",
                "CameraHybridAbi",
                "NativeViewCameraApple",
                "AppSceneHybridAbi",
                "NativeViewAppSceneApple",
                "NativeViewSvgSwiftUI",
                "NativeViewImageSwiftUI",
                "NativeViewToggleSwiftUI",
                "NativeViewGaugeSwiftUI",
                "NativeViewProgressSwiftUI",
                "NativeViewDateTextSwiftUI",
                "NativeViewChartsSwiftUI",
                "NativeViewTextInputSwiftUI",
            ],
            path: "Sources/NativeViewStandardSwift"
        ),
    ],
    swiftLanguageModes: [.v6]
)

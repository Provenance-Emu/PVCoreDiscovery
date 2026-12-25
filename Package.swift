// swift-tools-version:6.0
// The swift-tools-version declares the minimum version of Swift required to build this package.
import Foundation
import PackageDescription

// The binary covers iOS, tvOS, their simulators and Mac Catalyst.
let prebuilt = ProcessInfo.processInfo.environment["PV_CORE_LOADER_BINARY"] == "1"
let modules = prebuilt ? ["PVCoreLoaderLink"] : ["PVCoreLoader"]

let package = Package(
    name: "PVCoreDiscovery",
    platforms: prebuilt ? [.iOS(.v17), .tvOS(.v17), .macCatalyst(.v17)] : [
        .iOS(.v17),
        .tvOS(.v17),
        .watchOS("9.3"),
        .macOS(.v14),
        .macCatalyst(.v17),
        .visionOS(.v1)
    ],
    products: [
        // Products define the executables and libraries a package produces, making them visible to other packages.
        .library(
            name: "PVCoreLoader",
            targets: modules)
    ],
    dependencies: [
        .package(url: "https://github.com/Provenance-Emu/PVSystems.git", exact: "1.0.5"),
        .package(url: "https://github.com/Provenance-Emu/PVHashing.git", exact: "1.0.1"),
        .package(url: "https://github.com/Provenance-Emu/PVCoreSDK.git", revision: "9248e05e2560f88a521ad55a3f672a73ca655459"),
        .package(url: "https://github.com/Provenance-Emu/PVPlists.git", exact: "1.0.0"),
        .package(url: "https://github.com/Provenance-Emu/PVLogging.git", .upToNextMinor(from: "1.0.1")),
        .package(url: "https://github.com/Provenance-Emu/PVFeatureFlags.git", exact: "1.0.0"),

    ],
    targets: (prebuilt ? [
        .binaryTarget(
            name: "PVCoreLoader",
            url: "https://github.com/Provenance-Emu/PVCoreDiscovery/releases/download/1.0.0/PVCoreLoader.xcframework.zip",
            checksum: "fd8d4dde1d1165373686e08794369f37f3e56f7da29a7d5305c046b6a32f8d67"
        ),
        .target(
            name: "PVCoreLoaderLink",
            dependencies: [
                "PVCoreLoader",
                "PVCoreLoaderResources",
                .product(name: "PVSystems", package: "PVSystems"),
                .product(name: "PVHashing", package: "PVHashing"),
                .product(name: "PVCoreBridge", package: "PVCoreSDK"),
                .product(name: "PVPrimitives", package: "PVCoreSDK"),
                .product(name: "PVFeatureFlags", package: "PVFeatureFlags"),
                .product(name: "PVEmulatorCore", package: "PVCoreSDK"),
                "PVLogging",
                .product(name: "PVPlists", package: "PVPlists"),
                .product(name: "PVSupport", package: "PVCoreSDK")
            ]
        )
    ] : [
        .target(
            name: "PVCoreLoader",
            dependencies: [
                "PVCoreLoaderResources",
                .product(name: "PVSystems", package: "PVSystems"),
                .product(name: "PVHashing", package: "PVHashing"),
                .product(name: "PVCoreBridge", package: "PVCoreSDK"),
                .product(name: "PVPrimitives", package: "PVCoreSDK"),
                .product(name: "PVFeatureFlags", package: "PVFeatureFlags"),
                .product(name: "PVEmulatorCore", package: "PVCoreSDK"),
                "PVLogging",
                .product(name: "PVPlists", package: "PVPlists"),
                .product(name: "PVSupport", package: "PVCoreSDK")
            ],
            exclude: ["Resources"]
        ),
        .testTarget(
            name: "PVCoreLoaderTests",
            dependencies: [
                "PVCoreLoader",
                .product(name: "PVPrimitives", package: "PVCoreSDK")
            ])
    ]) + [
        .target(
            name: "PVCoreLoaderResources",
            path: "Sources/PVCoreLoader/Resources",
            resources: [.process("CoreCapabilities.json"), .copy("RetroArchCore.plist")]
        )
    ],
    swiftLanguageModes: [.v5, .v6]
)

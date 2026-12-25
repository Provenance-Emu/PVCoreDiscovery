// swift-tools-version:6.0
// The swift-tools-version declares the minimum version of Swift required to build this package.
import PackageDescription

let package = Package(
    name: "PVCoreDiscovery",
    platforms: [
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
            targets: ["PVCoreLoader"])
    ],
    dependencies: [
        .package(url: "https://github.com/Provenance-Emu/PVCoreSDK.git", revision: "9248e05e2560f88a521ad55a3f672a73ca655459"),
        .package(url: "https://github.com/Provenance-Emu/PVPlists.git", exact: "1.0.0"),
        .package(url: "https://github.com/Provenance-Emu/PVLogging.git", .upToNextMinor(from: "1.0.1")),
        .package(url: "https://github.com/Provenance-Emu/PVFeatureFlags.git", exact: "1.0.0"),

    ],
    targets: [
        .target(
            name: "PVCoreLoader",
            dependencies: [
                .product(name: "PVCoreBridge", package: "PVCoreSDK"),
                .product(name: "PVPrimitives", package: "PVCoreSDK"),
                .product(name: "PVFeatureFlags", package: "PVFeatureFlags"),
                .product(name: "PVEmulatorCore", package: "PVCoreSDK"),
                "PVLogging",
                .product(name: "PVPlists", package: "PVPlists"),
                .product(name: "PVSupport", package: "PVCoreSDK")
            ],
            resources: [
                .process("Resources/CoreCapabilities.json"),
                .copy("Resources/RetroArchCore.plist")
            ]
        ),

        .testTarget(
            name: "PVCoreLoaderTests",
            dependencies: [
                "PVCoreLoader",
                .product(name: "PVPrimitives", package: "PVCoreSDK")
            ])
    ],
    swiftLanguageModes: [.v5, .v6]
)

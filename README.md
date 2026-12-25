# PVCoreDiscovery

SwiftPM product `PVCoreLoader` provides runtime discovery, libretro scanning and core recommendations. It uses PVCoreSDK and does not require a checkout of the app or emulator sources.

Extracted from Provenance 8a7617a893. Keep Sources/PVCoreLoader/Resources/RetroArchCore.plist byte-identical to CoresRetro/RetroArch/Core.plist in the consuming Provenance revision. Catalyst continues to use the host's CatalystRetroArch.plist. The five-core integration test lives in Provenance/PVCoreLoader. Scanner and recommendation tests live here.

## Precompiled Apple builds

Source remains the default. For iOS, tvOS, their simulators and Mac Catalyst,
set `PV_CORE_LOADER_BINARY=1` during package resolution and the build to use the static
PVCoreLoader XCFramework from release 1.0.0. Keep the SwiftPM product dependency
so its resource bundle and SDK dependencies are included. Unset the variable
and resolve from a clean build directory to return to source.

Use the release tag's commit SHA with SwiftPM's `revision:` requirement.
SwiftPM rejects `exact:` and `from:` while PVCoreSDK is pinned by revision.

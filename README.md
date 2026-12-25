# PVCoreDiscovery

SwiftPM product `PVCoreLoader` provides runtime discovery, libretro scanning and core recommendations. It uses PVCoreSDK and does not require a checkout of the app or emulator sources.

Extracted from Provenance 8a7617a893. Keep Sources/PVCoreLoader/Resources/RetroArchCore.plist byte-identical to CoresRetro/RetroArch/Core.plist in the consuming Provenance revision. Catalyst continues to use the host's CatalystRetroArch.plist. The five-core integration test lives in Provenance/PVCoreLoader. Scanner and recommendation tests live here.

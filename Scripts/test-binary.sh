#!/usr/bin/env bash
set -euo pipefail
: "${GITHUB_REF_NAME:?Supply the published version tag}"
# Refuse to certify a later tag against an older binary.
swift package dump-package | jq -e --arg suffix "/releases/download/$GITHUB_REF_NAME/PVCoreLoader.xcframework.zip" \
    '.targets[] | select(.name == "PVCoreLoader" and .type == "binary") | .url | endswith($suffix)' >/dev/null
client=$(mktemp -d)
cd "$client"
mkdir -p Tests/ConsumerTests
cat > Package.swift <<EOF
// swift-tools-version:6.0
import PackageDescription
let package = Package(name: "Consumer", platforms: [.iOS(.v17)], dependencies: [
    .package(url: "https://github.com/Provenance-Emu/PVCoreDiscovery.git", exact: "$GITHUB_REF_NAME")
], targets: [
    .testTarget(name: "ConsumerTests", dependencies: [.product(name: "PVCoreLoader", package: "PVCoreDiscovery")])
])
EOF
cat > Tests/ConsumerTests/BinaryTests.swift <<'EOF'
import XCTest
import UIKit
import PVCoreLoader

final class BinaryTests: XCTestCase {
    func testBinaryResources() {
        let core = "gambatte.libretro.framework"
        XCTAssertEqual(CoreRecommendationEngine.pickerDefault(for: "com.provenance.gb", availableCoreIdentifiers: [core])?.coreIdentifier, core)
        _ = CoreLoader.getCorePlists()
    }
}
EOF
# Allow short CDN propagation delays after publication.
for attempt in {1..4}; do
    if swift package resolve; then break; fi
    if [[ "$attempt" == 4 ]]; then exit 1; fi
    sleep 10
done
udid=$(xcrun simctl list devices available -j | jq -er '[.devices[] | .[] | select(.name | startswith("iPhone"))][0].udid')
xcodebuild test -skipMacroValidation -scheme Consumer-Package -destination "id=$udid" \
    -derivedDataPath "$client/dd" CODE_SIGNING_ALLOWED=NO
find "$client/dd/Build/Products/Debug-iphonesimulator" -name PVCoreLoader.framework | grep .
find "$client/dd/Build/Products/Debug-iphonesimulator/ConsumerTests.xctest" -path '*PVCoreLoaderResources.bundle/CoreCapabilities.json' | grep .

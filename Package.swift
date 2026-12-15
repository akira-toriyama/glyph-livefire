// swift-tools-version: 6.0
// t-003k live fire, commit 2: a manifest the v2 checker can read too.
import PackageDescription

let package = Package(
    name: "Probe",
    platforms: [.macOS(.v14)],
    targets: [
        .target(name: "Probe"),
    ]
)

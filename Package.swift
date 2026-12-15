// swift-tools-version: 6.0
// t-003k live fire: a manifest whose string holds /* before the floor.
import PackageDescription

let package = Package(
    name: "Probe",
    platforms: [.macOS(.v14)],
    targets: [
        .target(name: "Probe", exclude: ["Fixtures/**/*.txt"]),
    ]
)

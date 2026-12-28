// swift-tools-version:6.0
import PackageDescription
let package = Package(
    name: "mini",
    platforms: [.macOS(.v13)],
    targets: [
        .target(name: "Mini"),
        .testTarget(name: "MiniTests", dependencies: ["Mini"]),
    ]
)

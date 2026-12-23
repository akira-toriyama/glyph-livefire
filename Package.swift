// swift-tools-version: 6.0
import PackageDescription

let package = Package(
    name: "Probe",
    targets: [
        .target(name: "Greeting"),
        .target(name: "Farewell"),
        .testTarget(name: "FarewellTests", dependencies: ["Farewell"]),
        .testTarget(name: "GreetingTests", dependencies: ["Greeting"]),
    ]
)

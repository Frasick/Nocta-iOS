// swift-tools-version: 5.9
import PackageDescription

let package = Package(
    name: "NoctaCore",
    platforms: [.iOS(.v16), .macOS(.v13)],
    products: [
        .library(name: "NoctaCore", targets: ["NoctaCore"])
    ],
    targets: [
        .target(name: "NoctaCore"),
        .testTarget(name: "NoctaCoreTests", dependencies: ["NoctaCore"])
    ]
)

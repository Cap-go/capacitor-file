// swift-tools-version: 5.9
import PackageDescription

let package = Package(
    name: "CapgoCapacitorFile",
    platforms: [.iOS(.v16)],
    products: [
        .library(
            name: "CapgoCapacitorFile",
            targets: ["CapacitorFilePlugin"])
    ],
    dependencies: [
        .package(url: "https://github.com/ionic-team/capacitor.git", from: "9.0.0")
    ],
    targets: [
        .target(
            name: "CapacitorFilePlugin",
            dependencies: [
                .product(name: "Capacitor", package: "capacitor")
            ],
            path: "ios/Sources/CapacitorFilePlugin"),
        .testTarget(
            name: "CapacitorFilePluginTests",
            dependencies: ["CapacitorFilePlugin"],
            path: "ios/Tests/CapacitorFilePluginTests")
    ]
)

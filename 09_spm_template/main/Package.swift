// swift-tools-version: 6.3
// ESP32-C6 firmware app built with the swift-esp SDK bundle.
import PackageDescription

let package = Package(
    name: "App",
    platforms: [.macOS(.v13)],
    products: [.library(name: "App", type: .static, targets: ["App"])],
    dependencies: [
        // Local checkout while swift-esp is unreleased.
        .package(name: "swift-esp", path: "../../../swift-esp")
    ],
    targets: [
        .target(
            name: "App",
            dependencies: [
                .product(name: "ESPCore", package: "swift-esp"),
                .product(name: "ESPBindings", package: "swift-esp"),
                .product(name: "ESPShims", package: "swift-esp"),
            ]
        )
    ]
)

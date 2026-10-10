// swift-tools-version: 6.1
// ESP32-C6 firmware app built with the swift-esp SDK bundle.
//
// Build:  . ~/esp/esp-idf/export.sh && idf.py build flash monitor
// The IDF CMake glue below cross-compiles this package with
// `swift build --swift-sdk esp32c6.swift-sdk`.

import PackageDescription

let package = Package(
    name: "App",
    platforms: [.macOS(.v14)],
    products: [
        .library(name: "App", type: .static, targets: ["App"])
    ],
    dependencies: [
        // Local checkout while swift-esp is private; switch to a URL
        // dependency once it is released.
        .package(path: "../../../swift-esp"),
    ],
    targets: [
        .target(
            name: "App",
            dependencies: [
                .product(name: "ESPCore", package: "swift-esp"),
                .product(name: "ESPBindings", package: "swift-esp"),
                .product(name: "CESPIDF", package: "swift-esp"),
            ]
        ),
    ]
)

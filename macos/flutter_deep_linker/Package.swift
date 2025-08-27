// swift-tools-version: 5.9
// The swift-tools-version declares the minimum version of Swift required to build this package.

import PackageDescription

let package = Package(
    name: "flutter_deep_linker",
    platforms: [
        .macOS(.v10_15)
    ],
    products: [
        .library(
            name: "flutter_deep_linker",
            targets: ["flutter_deep_linker"]),
    ],
    dependencies: [
        // Add any Swift dependencies here if needed in the future
    ],
    targets: [
        .target(
            name: "flutter_deep_linker",
            dependencies: [],
            path: "Classes"),
        .testTarget(
            name: "flutter_deep_linkerTests",
            dependencies: ["flutter_deep_linker"],
            path: "Tests"),
    ]
)

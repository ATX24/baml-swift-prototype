// swift-tools-version: 5.9
//
// DISTRIBUTION PACKAGE — used by the atx24/baml-swift-prototype mirror repo.
//
// This file is NOT used for local development (see Package.swift for that).
// CI runs scripts/stamp-distribution-package.sh to substitute 0.1.1
// and b85b4f1ae91a718176435a03a5324ac874d4465b1423c1d86a30945e9728c27d before pushing to the mirror repo.
//
// Users add this package via:
//   .package(url: "https://github.com/atx24/baml-swift-prototype.git", from: "0.1.1")

import PackageDescription

let package = Package(
    name: "BamlSwift",
    platforms: [
        .iOS(.v15),
        .macOS(.v12),
    ],
    products: [
        .library(name: "BamlSwift", targets: ["BamlSwift"]),
    ],
    dependencies: [
        .package(
            url: "https://github.com/apple/swift-protobuf.git",
            from: "1.28.0"
        ),
    ],
    targets: [
        // Pre-compiled Rust CFFI static library for all platforms/archs.
        // SPM downloads and caches this automatically.
        .binaryTarget(
            name: "BamlCFFI",
            url: "https://github.com/ATX24/baml-tvg/releases/download/0.1.1/BamlCFFI.xcframework.zip",
            checksum: "b85b4f1ae91a718176435a03a5324ac874d4465b1423c1d86a30945e9728c27d"
        ),

        .target(
            name: "BamlSwift",
            dependencies: [
                "BamlCFFI",
                .product(name: "SwiftProtobuf", package: "swift-protobuf"),
            ],
            path: "Sources/BamlSwift"
        ),
    ]
)

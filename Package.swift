// swift-tools-version:5.10

import PackageDescription

let package = Package(
    name: "NetworkKit",
    platforms: [
        .iOS(.v14),
        .macOS(.v12),
        .tvOS(.v14),
        .watchOS(.v9)
    ],
    products: [
        .library(
            name: "NetworkKit",
            targets: [
                "NetworkKit"
            ]
        )
    ],
    dependencies: [
        .package(url: "https://github.com/hornmichaels/CorePersistence.git", branch: "7-24"),
        .package(url: "https://github.com/hornmichaels/Merge.git", branch: "7-24"),
	.package(url: "https://github.com/vmanot/Swallow.git", revision: "2a37e106dc657ed064eb2be4a4eb399a2c3da302"),
        .package(url: "https://github.com/hornmichaels/SwiftAPI.git", branch: "7-24"),
    ],
    targets: [
        .target(
            name: "NetworkKit",
            dependencies: [
                "CorePersistence",
                "Merge",
                "Swallow",
                "SwiftAPI",
            ],
            path: "Sources",
            swiftSettings: []
        ),
    ]
)

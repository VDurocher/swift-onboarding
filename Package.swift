// swift-tools-version: 6.0

import PackageDescription

let package = Package(
    name: "SwiftOnboarding",
    platforms: [
        .iOS(.v16),
        .macOS(.v13)
    ],
    products: [
        .library(name: "SwiftOnboarding", targets: ["SwiftOnboarding"])
    ],
    targets: [
        .target(
            name: "SwiftOnboarding",
            dependencies: [],
            swiftSettings: [
                .enableUpcomingFeature("StrictConcurrency")
            ]
        ),
        .testTarget(
            name: "SwiftOnboardingTests",
            dependencies: ["SwiftOnboarding"]
        )
    ],
    swiftLanguageVersions: [.v6]
)

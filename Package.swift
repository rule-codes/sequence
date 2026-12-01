// swift-tools-version: 6.4

import PackageDescription

let package = Package(
    name: "sequence",
    platforms: [
        .macOS(.v27),
        .iOS(.v27),
        .tvOS(.v27),
        .watchOS(.v27),
        .visionOS(.v27),
    ],
    products: [
        .library(name: "Sequence", targets: ["Sequence"]),

        .library(name: "Sequence Foundation Integration", targets: ["Sequence Foundation Integration"]),
        .library(name: "Sequence Test Support", targets: ["Sequence Test Support"]),
    ],
    traits: [
        .trait(name: "CardinalSpan", description: "CardinalSpan integration")
    ],
    dependencies: [
        .package(url: "https://github.com/rule-codes/tagged", branch: "main"),

        .package(url: "https://github.com/rule-codes/ownership", branch: "main"),

        .package(
            url: "https://github.com/rule-codes/iterator",
            branch: "main"
        ),
        .package(
            url: "https://github.com/rule-codes/either",
            branch: "main"
        ),
        .package(
            url: "https://github.com/rule-codes/property",
            branch: "main"
        ),
        .package(
            url: "https://github.com/rule-codes/index",
            branch: "main"
        ),
        .package(
            url: "https://github.com/rule-codes/ordinal",
            branch: "main"
        ),
        .package(
            url: "https://github.com/rule-codes/cardinal",
            branch: "main"
        ),
        .package(
            url: "https://github.com/rule-codes/carrier",
            branch: "main"
        ),
    ],
    targets: [
        .testTarget(
            name: "Absorbed Sequence Cardinal Collect Tests",
            dependencies: [
                .target(name: "Sequence"),
                .product(name: "Cardinal", package: "cardinal"),
                .product(name: "Iterator", package: "iterator"),
                .product(name: "Ownership", package: "ownership"),
                .product(name: "Property", package: "property"),
            ],
            path: "Tests/Absorbed Sequence Cardinal Collect Tests"
        ),
        .testTarget(
            name: "Absorbed Cardinal Span Tests",
            dependencies: [
                .product(name: "Cardinal", package: "cardinal"),
                .product(name: "Ordinal", package: "ordinal"),
                .target(name: "Sequence", condition: .when(traits: ["CardinalSpan"])),
            ],
            path: "Tests/Absorbed Cardinal Span Tests"
        ),
        .target(
            name: "Sequence",
            dependencies: [
                .product(name: "Iterator", package: "iterator"),
                .product(name: "Cardinal", package: "cardinal"),
                .product(name: "Property", package: "property"),
                .product(name: "Carrier", package: "carrier"),
                .product(name: "Either", package: "either"),
                .product(name: "Ordinal", package: "ordinal"),
            ],
            path: "Sources/Sequence"
        ),

        .target(
            name: "Sequence Foundation Integration",
            dependencies: [
                .target(name: "Sequence")
            ],
            path: "Sources/Sequence Foundation Integration"
        ),
        .target(
            name: "Sequence Test Support",
            dependencies: [
                .target(name: "Sequence"),
                .product(name: "Carrier", package: "carrier"),
                .product(name: "Cardinal", package: "cardinal"),
                .product(name: "Iterator", package: "iterator"),
                .product(name: "Index Test Support", package: "index"),
            ],
            path: "Tests/Support"
        ),
        .testTarget(
            name: "Sequence Tests",
            dependencies: [
                .target(name: "Sequence"),
                .target(name: "Sequence Test Support"),
                .product(name: "Cardinal", package: "cardinal"),
                .product(name: "Either", package: "either"),
                .product(name: "Iterator", package: "iterator"),
                .product(name: "Ordinal", package: "ordinal"),
            ],
            path: "Tests/Sequence Tests"
        ),
        .testTarget(
            name: "Consolidated Sequence Property Tests",
            dependencies: [
                .product(name: "Tagged", package: "tagged"),

                .target(name: "Sequence"),
                .product(name: "Property", package: "property"),
                .product(name: "Cardinal", package: "cardinal"),
                .product(name: "Iterator", package: "iterator"),
                .product(name: "Ownership", package: "ownership"),
            ],
            path: "Tests/Consolidated swift-sequence-property"
        ),
    ],
    swiftLanguageModes: [.v6]
)

for target in package.targets where ![.system, .binary, .plugin, .macro].contains(target.type) {
    target.swiftSettings =
        (target.swiftSettings ?? []) + [
            .strictMemorySafety(),
            .enableUpcomingFeature("ExistentialAny"),
            .enableUpcomingFeature("InternalImportsByDefault"),
            .enableUpcomingFeature("MemberImportVisibility"),
            .enableUpcomingFeature("NonisolatedNonsendingByDefault"),
            .enableUpcomingFeature("InferIsolatedConformances"),
            .enableExperimentalFeature("Lifetimes"),
            .treatAllWarnings(as: .error),
        ]
}

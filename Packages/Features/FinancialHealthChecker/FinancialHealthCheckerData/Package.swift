// swift-tools-version: 6.2

import PackageDescription

let package = Package(
    name: "FinancialHealthCheckerData",
    platforms: [.iOS(.v17), .macOS(.v14)],
    products: [
        .library(
            name: "FinancialHealthCheckerData",
            targets: ["FinancialHealthCheckerData"]
        ),
    ],
    dependencies: [                                   // WHERE
        .package(path: "../FinancialHealthCheckerDomain"),
        .package(path: "../../../Core/Networking"),
        .package(path: "../../../Core/Storage"),
    ],
    targets: [
        .target(
            name: "FinancialHealthCheckerData",
            dependencies: [                           // WHICH products
                .product(name: "FinancialHealthCheckerDomain", package: "FinancialHealthCheckerDomain"),
                .product(name: "Networking", package: "Networking"),
                .product(name: "Storage", package: "Storage"),
            ]
        ),
        .testTarget(
            name: "FinancialHealthCheckerDataTests",
            dependencies: [
                "FinancialHealthCheckerData",
                .product(name: "FinancialHealthCheckerDomain", package: "FinancialHealthCheckerDomain"),
                .product(name: "Networking", package: "Networking"),
            ],
            resources: [.copy("Fixtures")]
        ),
    ],
    swiftLanguageModes: [.v6]
)

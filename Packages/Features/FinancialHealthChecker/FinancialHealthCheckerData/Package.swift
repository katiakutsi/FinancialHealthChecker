// swift-tools-version: 6.2
// The swift-tools-version declares the minimum version of Swift required to build this package.

import PackageDescription

let package = Package(
    name: "FinancialHealthCheckerData",
    platforms: [.iOS(.v17), .macOS(.v14)],
    products: [
        // Products define the executables and libraries a package produces, making them visible to other packages.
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
        // Targets are the basic building blocks of a package, defining a module or a test suite.
        // Targets can depend on other targets in this package and products from dependencies.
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
            dependencies: ["FinancialHealthCheckerData"]
        ),
    ],
    swiftLanguageModes: [.v6]
)

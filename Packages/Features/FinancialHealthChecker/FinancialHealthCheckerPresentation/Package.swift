// swift-tools-version: 6.2
// The swift-tools-version declares the minimum version of Swift required to build this package.

import PackageDescription

let package = Package(
    name: "FinancialHealthCheckerPresentation",
    defaultLocalization: "en",
    platforms: [.iOS(.v17), .macOS(.v14)],
    products: [
        .library(
            name: "FinancialHealthCheckerPresentation",
            targets: ["FinancialHealthCheckerPresentation"]
        ),
    ],
    dependencies: [
        .package(path: "../FinancialHealthCheckerDomain"),
        .package(path: "../../../Core/DesignSystem")
    ],
    targets: [
        .target(
            name: "FinancialHealthCheckerPresentation",
            dependencies: [
                .product(name: "FinancialHealthCheckerDomain", package: "FinancialHealthCheckerDomain"),
                .product(name: "DesignSystem", package: "DesignSystem")
            ]
        ),
        .testTarget(
            name: "FinancialHealthCheckerPresentationTests",
            dependencies: [
                "FinancialHealthCheckerPresentation",
                .product(name: "FinancialHealthCheckerDomain", package: "FinancialHealthCheckerDomain")
            ]
        ),
    ]
)

// swift-tools-version: 5.9

import PackageDescription

let package = Package(
    name: "OMSAlertController",
    platforms: [
        .iOS(.v15)
    ],
    products: [
        .library(
            name: "OMSAlertController",
            targets: ["OMSAlertController"]
        )
    ],
    targets: [
        .target(
            name: "OMSAlertController",
            resources: [
                .process("Resources")
            ]
        ),
        .testTarget(
            name: "OMSAlertControllerTests",
            dependencies: ["OMSAlertController"]
        )
    ]
)

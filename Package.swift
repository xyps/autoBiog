// swift-tools-version: 5.10

import PackageDescription

let package = Package(
    name: "AutoBiog",
    platforms: [
        .iOS(.v17),
        .macOS(.v14)
    ],
    products: [
        .library(
            name: "AutoBiog",
            targets: ["AutoBiog"]
        ),
    ],
    dependencies: [
    ],
    targets: [
        .target(
            name: "AutoBiog",
            dependencies: ["DataModels", "DataStorage", "BackendServices", "BackendManagers", "FrontEndViews", "FrontEndExtensions"],
            path: "Sources/AutoBiog"
        ),
        .target(
            name: "DataModels",
            path: "data/Models"
        ),
        .target(
            name: "DataStorage",
            dependencies: ["DataModels"],
            path: "data/Storage"
        ),
        .target(
            name: "BackendServices",
            dependencies: ["DataModels", "DataStorage"],
            path: "backEnd/Services"
        ),
        .target(
            name: "BackendManagers",
            dependencies: ["DataModels", "DataStorage", "BackendServices"],
            path: "backEnd/Managers"
        ),
        .target(
            name: "FrontEndViews",
            dependencies: ["DataModels", "DataStorage", "BackendServices", "BackendManagers", "FrontEndExtensions"],
            path: "frontEnd/Views"
        ),
        .target(
            name: "FrontEndExtensions",
            path: "frontEnd/Extensions"
        ),
        .testTarget(
            name: "AutoBiogTests",
            dependencies: ["AutoBiog"]
        ),
    ]
)

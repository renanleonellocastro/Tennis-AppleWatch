// swift-tools-version: 6.0
import PackageDescription

let package = Package(
    name: "Tennis",
    platforms: [.macOS(.v14), .watchOS(.v10)],
    products: [
        .library(name: "TennisCore", targets: ["TennisCore"]),
        .library(name: "TennisShare", targets: ["TennisShare"]),
        .library(name: "TennisKit", targets: ["TennisKit"]),
        .executable(name: "share-fixtures", targets: ["ShareFixtures"]),
        .executable(name: "source-rules", targets: ["SourceRulesTool"]),
    ],
    targets: [
        .target(name: "TennisCore"),
        .target(name: "TennisShare", dependencies: ["TennisCore"]),
        .testTarget(name: "TennisShareTests", dependencies: ["TennisShare"]),
        .target(name: "TennisKit", dependencies: ["TennisCore", "TennisShare"]),
        .testTarget(name: "TennisKitTests", dependencies: ["TennisKit"]),
        .executableTarget(name: "ShareFixtures", dependencies: ["TennisCore", "TennisShare"]),
        .target(name: "SourceRules"),
        .executableTarget(name: "SourceRulesTool", dependencies: ["SourceRules"]),
        .testTarget(name: "SourceRulesTests", dependencies: ["SourceRules"]),
        .testTarget(name: "TennisCoreTests", dependencies: ["TennisCore"]),
    ]
)

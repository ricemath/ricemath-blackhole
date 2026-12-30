// swift-tools-version: 6.0
import PackageDescription

let package = Package(
    name: "RiceMathBlackhole",
    products: [
        .library(name: "RiceMathBlackhole", targets: ["RiceMathBlackhole"]),
        .executable(name: "RiceMathBlackholeExample", targets: ["RiceMathBlackholeExample"]),
    ],
    targets: [
        .systemLibrary(name: "CRiceMathBlackhole", path: "Sources/CRiceMathBlackhole"),
        .target(name: "RiceMathBlackhole", dependencies: ["CRiceMathBlackhole"]),
        .executableTarget(
            name: "RiceMathBlackholeExample",
            dependencies: ["RiceMathBlackhole"]
        ),
        .testTarget(
            name: "RiceMathBlackholeTests",
            dependencies: ["RiceMathBlackhole"],
            path: "tests/RiceMathBlackholeTests"
        ),
    ],
    swiftLanguageModes: [.v6]
)

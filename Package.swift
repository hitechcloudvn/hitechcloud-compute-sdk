// swift-tools-version:5.9
// Swift Package for the HiTechCloud Compute SDK. The sources live in swift/; this manifest sits at the
// repository root because SwiftPM resolves packages by git tag from the root.
import PackageDescription

let package = Package(
    name: "HiTechCloudCompute",
    platforms: [.iOS(.v15), .macOS(.v12), .tvOS(.v15), .watchOS(.v8)],
    products: [
        .library(name: "HiTechCloudCompute", targets: ["HiTechCloudCompute"]),
    ],
    targets: [
        .target(
            name: "HiTechCloudCompute",
            path: "swift/Sources/HiTechCloudCompute"
        ),
        .testTarget(
            name: "HiTechCloudComputeTests",
            dependencies: ["HiTechCloudCompute"],
            path: "swift/Tests/HiTechCloudComputeTests"
        ),
        .executableTarget(
            name: "HiTechCloudComputeExample",
            dependencies: ["HiTechCloudCompute"],
            path: "swift/Examples/Basic"
        ),
    ]
)

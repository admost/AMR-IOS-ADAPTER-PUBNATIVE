// swift-tools-version:5.3
import PackageDescription

let package = Package(
    name: "AMRAdapterPubnative",
    platforms: [
        .iOS(.v12)
    ],
    products: [
        .library(
            name: "AMRAdapterPubnative",
            targets: ["AMRAdapterPubnative"]
        )
    ],
    dependencies: [
        .package(url: "https://github.com/admost/AMR-IOS-SDK.git", from: "1.5.85")
    ],
    targets: [
        .target(
            name: "AMRAdapterPubnative",
            dependencies: [
                "AMRAdapterPubnativeLib",
                "HyBid",
                .product(name: "AMRSDK", package: "AMR-IOS-SDK")
            ],
            path: "AMRAdapterPubnative",
            exclude: ["Libs"],
            linkerSettings: [
                .linkedLibrary("c++")
            ]
        ),
        .binaryTarget(
            name: "AMRAdapterPubnativeLib",
            url: "https://github.com/admost/AMR-IOS-ADAPTER-PUBNATIVE/releases/download/3.10.1/AMRAdapterPubnative.xcframework.zip",
            checksum: "0cec9343d2b9262a70b3fac76d2d25ac762162bc315aecf13639165008406cd6"
        ),
        .binaryTarget(
            name: "HyBid",
            url: "https://github.com/pubnative/pubnative-hybid-ios-sdk/releases/download/3.10.1/HyBid.xcframework.zip",
            checksum: "af1c4ca039f53067a02f10bf9e46e604ed6e1a37a1bb747d5e474c1587cf1efb"
        )
    ]
)

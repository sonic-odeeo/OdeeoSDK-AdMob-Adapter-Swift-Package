// swift-tools-version: 5.9
//
//  Package.swift
//  OdeeoAdMobAdapter
//
//  Copyright © 2026 Odeeo. All rights reserved.
//

import PackageDescription

let package = Package(
    name: "OdeeoAdMobAdapter",
    platforms: [
        .iOS(.v13)
    ],
    products: [
        .library(
            name: "OdeeoAdMobAdapter",
            targets: ["OdeeoAdMobAdapterTarget"]
        )
    ],
    dependencies: [
        .package(url: "https://github.com/sonic-odeeo/OdeeoSDK-Swift-Package.git", from: "3.13.0"),
        // Lower bound is GMA_SDK_VERSION in .gitlab-ci.yml, the version the binary is built against.
        .package(url: "https://github.com/googleads/swift-package-manager-google-mobile-ads.git", "12.14.0"..<"14.0.0")
    ],
    targets: [
        .binaryTarget(
            name: "OdeeoAdMobAdapter",
            url: "https://d2gr5do4v7ahfp.cloudfront.net/sdk/ios/OdeeoAdMobAdapter-v1.1.0.zip",
            checksum: "612febfe377cc9a7cee40985d007f143d28d1780c788f92baf9d937afda6574d"
        ),
        .target(
            name: "OdeeoAdMobAdapterTarget",
            dependencies: [
                "OdeeoAdMobAdapter",
                .product(name: "OdeeoSDK", package: "OdeeoSDK-Swift-Package"),
                .product(name: "GoogleMobileAds", package: "swift-package-manager-google-mobile-ads")
            ],
            path: "SPM/OdeeoAdMobAdapterTarget"
        )
    ]
)

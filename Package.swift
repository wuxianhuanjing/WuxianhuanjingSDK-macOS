// swift-tools-version: 6.2
//
//  Package.swift
//  WuxianhuanjingSDK
//
//  Copyright (c) 2026 深圳市无限幻境科技有限公司
//

import PackageDescription

let package = Package(
    name: "WuxianhuanjingSDK",
    platforms: [.macOS(.v13)],
    products: [
        .library(name: "WuxianhuanjingSDK", targets: ["WuxianhuanjingSDK"]),
        .library(name: "WuxianhuanjingRealtimeBeautyWorkerSupport", targets: ["WuxianhuanjingRealtimeBeautyWorkerSupport"])
    ],
    dependencies: [
        .package(url: "https://github.com/AgoraIO/AgoraRtcEngine_macOS.git", exact: "4.6.2")
    ],
    targets: [
        .target(
            name: "WuxianhuanjingSDK",
            dependencies: [
                .product(name: "RtcBasic", package: "AgoraRtcEngine_macOS"),
                "BeautyIPC",
                "QCloudCore",
                "QCloudCOSXML"
            ],
            path: "Sources/WuxianhuanjingSDK"
        ),
        .target(name: "BeautyIPC", path: "Sources/Beauty/IPC"),
        .target(
            name: "WuxianhuanjingRealtimeBeautyWorkerSupport",
            dependencies: ["BeautyIPC", "BeautyBridge"],
            path: "Sources/Beauty/WorkerSupport"
        ),
        .target(
            name: "BeautyBridge",
            dependencies: [
                .product(name: "RtcBasic", package: "AgoraRtcEngine_macOS"),
                .product(name: "ClearVision", package: "AgoraRtcEngine_macOS")
            ],
            path: "Sources/Beauty/Bridge",
            publicHeadersPath: "include"
        ),
        .binaryTarget(
            name: "QCloudCore",
            url: "https://wuxianhuanjing.oss-cn-shenzhen.aliyuncs.com/sdk/macos/deps/v2/QCloudCore-6.5.7.xcframework.zip",
            checksum: "7417468468b0615328c6ebaeda21177da4b203691ed9dcae0835f2c143aa362c"
        ),
        .binaryTarget(
            name: "QCloudCOSXML",
            url: "https://wuxianhuanjing.oss-cn-shenzhen.aliyuncs.com/sdk/macos/deps/v2/QCloudCOSXML-6.5.7.xcframework.zip",
            checksum: "8b8f43fdb2e38744f57c5cb3f1cbc709df700d01b520f334a94702ab6d03ab80"
        )
    ]
)

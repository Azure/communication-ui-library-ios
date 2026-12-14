// swift-tools-version:5.9
//
//  Copyright (c) Microsoft Corporation. All rights reserved.
//  Licensed under the MIT License.
//

import PackageDescription

// Vendored copy of Azure Communication Chat SDK 1.3.7 (https://github.com/Azure/SwiftPM-AzureCommunicationChat,
// archived), used only by AzureCommunicationUIChat. The upstream package declares iOS 13 but resolves
// AzureCommunicationCommon 1.3.8+ (required by the Calling SDK 3.x), which declares iOS 15; Xcode 26 rejects that
// combination. This copy declares iOS 15. Source files are unchanged.
let package = Package(
    name: "AzureCommunicationChat",
    platforms: [
        .iOS(.v15)
    ],
    products: [
        .library(name: "AzureCommunicationChat", targets: ["AzureCommunicationChat"])
    ],
    dependencies: [
        .package(url: "https://github.com/Azure/SwiftPM-AzureCore.git", exact: "1.0.0-beta.16"),
        .package(url: "https://github.com/Azure/SwiftPM-AzureCommunicationCommon.git", from: "1.3.8"),
        .package(url: "https://github.com/microsoft/trouter-client-ios.git", exact: "0.2.0")
    ],
    targets: [
        .target(
            name: "AzureCommunicationChat",
            dependencies: [
                .product(name: "AzureCore", package: "SwiftPM-AzureCore"),
                .product(name: "AzureCommunicationCommon", package: "SwiftPM-AzureCommunicationCommon"),
                .product(name: "Trouter", package: "trouter-client-ios")
            ],
            path: "Source"
        )
    ]
)

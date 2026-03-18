// swift-tools-version: 6.2
// The swift-tools-version declares the minimum version of Swift required to build this package.

import PackageDescription

let package = Package(
    name: "MySharedPackage",
    products: [
        // Products define the executables and libraries a package produces, making them visible to other packages.
        .library(
            name: "MySharedPackage",
            targets: ["MySharedLibrary"]
        ),
    ],
    targets: [
        // Targets are the basic building blocks of a package, defining a module or a test suite.
        // Targets can depend on other targets in this package and products from dependencies.
        .binaryTarget(name: "MySharedLibrary",
                      url:"https://github.com/arijits95/my-shared-library-xc-framework/releases/download/0.0.1/MySharedLibrary.xcframework.zip",
                      checksum: "28559f6dab0157dd40c1bbd511147f14db43d27d028315d2eecdd18998292e25"
        ),

    ]
)

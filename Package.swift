// swift-tools-version:5.5

import PackageDescription

// SwiftPM cannot mix Swift and Objective-C in one target, hence `PromiseKitObjC` + `PromiseKit`.
let package = Package(
    name: "PromiseKit",
    platforms: [.iOS(.v15), .macOS(.v10_15), .tvOS(.v15), .watchOS(.v8)],
    products: [
        .library(name: "PromiseKit", targets: ["PromiseKit"]),
        .library(name: "CancellablePromiseKit", targets: ["CancellablePromiseKit"]),
    ],
    targets: [
        .target(
            name: "PromiseKitObjC",
            // Both are `#import`ed by other implementation files.
            exclude: ["NSMethodSignatureForBlock.m", "PMKCallVariadicBlock.m"]
        ),
        .target(name: "PromiseKit", dependencies: ["PromiseKitObjC"], exclude: ["Info.plist"]),
        .target(name: "CancellablePromiseKit", dependencies: ["PromiseKit"], exclude: ["LICENSE"]),

        .target(name: "PMKSwiftTestHelpers", dependencies: ["PromiseKit"], path: "Tests/Helpers/Swift"),
        .target(name: "PMKObjCTestHelpers", dependencies: ["PromiseKit", "PMKSwiftTestHelpers"], path: "Tests/Helpers/ObjC"),

        .testTarget(name: "APlus", dependencies: ["PromiseKit"], path: "Tests/A+", exclude: ["README.md"]),
        .testTarget(name: "CorePromise", dependencies: ["PromiseKit"], path: "Tests/CorePromise"),
        .testTarget(name: "Deprecations", dependencies: ["PromiseKit"], path: "Tests/Deprecations"),
        .testTarget(
            name: "CoreObjC", dependencies: ["PromiseKit"], path: "Tests/CoreObjC",
            // `testErrorLeaks` throws Objective-C exceptions under ARC.
            cSettings: [.unsafeFlags(["-fobjc-arc-exceptions"])]
        ),
        .testTarget(name: "Bridging", dependencies: ["PromiseKit", "PMKObjCTestHelpers", "PMKSwiftTestHelpers"]),
        .testTarget(name: "BridgingObjC", dependencies: ["PromiseKit", "PMKObjCTestHelpers", "PMKSwiftTestHelpers"]),
        .testTarget(name: "CancellablePromiseKitTests", dependencies: ["CancellablePromiseKit"], path: "Tests/CancellablePromiseKit"),
    ],
    swiftLanguageVersions: [.v5]
)

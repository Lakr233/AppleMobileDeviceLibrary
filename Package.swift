// swift-tools-version:5.3

import PackageDescription

let package = Package(
    name: "AppleMobileDeviceLibrary",
    platforms: [
        .macOS(.v11),
    ],
    products: [
        .library(
            name: "AppleMobileDeviceLibrary",
            targets: ["AppleMobileDeviceLibrary"]
        ),
    ],
    dependencies: [
        .package(name: "OpenSSL", url: "https://github.com/Lakr233/openssl-spm.git", from: "4.1.1"),
    ],
    targets: [
        .target(name: "AppleMobileDeviceLibrary", dependencies: [
            "libimobiledevice",
            "libimobiledevice_glue",
            "libplist",
            "libusbmuxd",
            "libtatsu",
            "OpenSSL",
        ]),
        .binaryTarget(name: "libimobiledevice", url: "https://github.com/Lakr233/AppleMobileDeviceLibrary/releases/download/storage.228EBEC0-ADEF-4DEF-99B3-53F5AE7E8294/libimobiledevice.xcframework.zip", checksum: "3f5b31ba7d4fdbd6d31f5c2cd9f32a31f94dfccd462af3fbe2daed61ec3fb22c"),
        .binaryTarget(name: "libimobiledevice_glue", url: "https://github.com/Lakr233/AppleMobileDeviceLibrary/releases/download/storage.228EBEC0-ADEF-4DEF-99B3-53F5AE7E8294/libimobiledevice_glue.xcframework.zip", checksum: "0bbb827aa02c19ff5ec8f9848f26cd7e2a14bad6ee46bb9bc3fdc63abfcc7076"),
        .binaryTarget(name: "libplist", url: "https://github.com/Lakr233/AppleMobileDeviceLibrary/releases/download/storage.228EBEC0-ADEF-4DEF-99B3-53F5AE7E8294/libplist.xcframework.zip", checksum: "fb1d8f3864e5683b0ba7bbc6526fd8ead0d347d060765ddcbba7c39e2c5b85bd"),
        .binaryTarget(name: "libtatsu", url: "https://github.com/Lakr233/AppleMobileDeviceLibrary/releases/download/storage.228EBEC0-ADEF-4DEF-99B3-53F5AE7E8294/libtatsu.xcframework.zip", checksum: "f0bf28e2efc66c55a2b2a485028f69b0634c750c80af52d84ab53ede96cdced2"),
        .binaryTarget(name: "libusbmuxd", url: "https://github.com/Lakr233/AppleMobileDeviceLibrary/releases/download/storage.228EBEC0-ADEF-4DEF-99B3-53F5AE7E8294/libusbmuxd.xcframework.zip", checksum: "1cfbcff37ea92801abbe082a3e067cd43b78da0fd140f5609cd8db20035270f1"),
    ]
)


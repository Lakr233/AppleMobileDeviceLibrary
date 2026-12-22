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
        .binaryTarget(name: "libimobiledevice", url: "https://github.com/Lakr233/AppleMobileDeviceLibrary/releases/download/storage.AF9A0A17-F174-44E3-AAC7-81AD25E5FB9B/libimobiledevice.xcframework.zip", checksum: "5a1c6784911bd80b0b3a815f891a86e01e9250b68417dd0f8d430b3002e9df35"),
        .binaryTarget(name: "libimobiledevice_glue", url: "https://github.com/Lakr233/AppleMobileDeviceLibrary/releases/download/storage.AF9A0A17-F174-44E3-AAC7-81AD25E5FB9B/libimobiledevice_glue.xcframework.zip", checksum: "c8378f4aa8dc07029eb0cfbb75dc8b401bc334edd23a01f74fe19d99fe84b4b0"),
        .binaryTarget(name: "libplist", url: "https://github.com/Lakr233/AppleMobileDeviceLibrary/releases/download/storage.AF9A0A17-F174-44E3-AAC7-81AD25E5FB9B/libplist.xcframework.zip", checksum: "8eef1eb9ce49c65f0f5deca84df8b7ff60d4752f0fa90f949d12952da242ab64"),
        .binaryTarget(name: "libtatsu", url: "https://github.com/Lakr233/AppleMobileDeviceLibrary/releases/download/storage.AF9A0A17-F174-44E3-AAC7-81AD25E5FB9B/libtatsu.xcframework.zip", checksum: "d18ce727129be45b63e0142706c01314ed50d148c3ee32e278dd516a92cd561c"),
        .binaryTarget(name: "libusbmuxd", url: "https://github.com/Lakr233/AppleMobileDeviceLibrary/releases/download/storage.AF9A0A17-F174-44E3-AAC7-81AD25E5FB9B/libusbmuxd.xcframework.zip", checksum: "9a47d364dd5d7681785d3256cc4c10ed179d85ce6d1e9de222873e657ac0957f"),
    ]
)


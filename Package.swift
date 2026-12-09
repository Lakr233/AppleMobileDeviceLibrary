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
        .binaryTarget(name: "libimobiledevice", url: "https://github.com/Lakr233/AppleMobileDeviceLibrary/releases/download/storage.5B3C39C3-8879-41B0-B2E0-A008232B611B/libimobiledevice.xcframework.zip", checksum: "d15b6440f163d78cd185f3fd2d6abc217eaceb838a7a2b5a914b81a26efc719a"),
        .binaryTarget(name: "libimobiledevice_glue", url: "https://github.com/Lakr233/AppleMobileDeviceLibrary/releases/download/storage.5B3C39C3-8879-41B0-B2E0-A008232B611B/libimobiledevice_glue.xcframework.zip", checksum: "b123b47ed44f16d26a99bb25b95d58b4e5011ac811f1801086e65f3a3829f7ad"),
        .binaryTarget(name: "libplist", url: "https://github.com/Lakr233/AppleMobileDeviceLibrary/releases/download/storage.5B3C39C3-8879-41B0-B2E0-A008232B611B/libplist.xcframework.zip", checksum: "674d4b81bd13292034295c3d6d4b00733601d7219d1eb492b31606c41bc7de9d"),
        .binaryTarget(name: "libtatsu", url: "https://github.com/Lakr233/AppleMobileDeviceLibrary/releases/download/storage.5B3C39C3-8879-41B0-B2E0-A008232B611B/libtatsu.xcframework.zip", checksum: "16b7986f803e81a1be26c2ddc19060fa09bd69cf6730e6a7df13b182baecfa43"),
        .binaryTarget(name: "libusbmuxd", url: "https://github.com/Lakr233/AppleMobileDeviceLibrary/releases/download/storage.5B3C39C3-8879-41B0-B2E0-A008232B611B/libusbmuxd.xcframework.zip", checksum: "c12c43acf7895a665428c782fb1f1a0721359013a354413e64b7e56f7b0ad877"),
    ]
)


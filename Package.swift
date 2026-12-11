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
        .binaryTarget(name: "libimobiledevice", url: "https://github.com/Lakr233/AppleMobileDeviceLibrary/releases/download/storage.F0707CEC-A990-4750-A934-D632B212B03E/libimobiledevice.xcframework.zip", checksum: "74cc808bf227116a8047fbcf342cafab48a2d8a7fa5071e12fe0e028563dc159"),
        .binaryTarget(name: "libimobiledevice_glue", url: "https://github.com/Lakr233/AppleMobileDeviceLibrary/releases/download/storage.F0707CEC-A990-4750-A934-D632B212B03E/libimobiledevice_glue.xcframework.zip", checksum: "58aa00730cb970a849f157c40af255817c1df21e10b02ba023f4640e97b37eb8"),
        .binaryTarget(name: "libplist", url: "https://github.com/Lakr233/AppleMobileDeviceLibrary/releases/download/storage.F0707CEC-A990-4750-A934-D632B212B03E/libplist.xcframework.zip", checksum: "57b34ff1be7c6f9cda53e16fa3cb0d5264093fad785fe8c9b55bc942bf8f7b42"),
        .binaryTarget(name: "libtatsu", url: "https://github.com/Lakr233/AppleMobileDeviceLibrary/releases/download/storage.F0707CEC-A990-4750-A934-D632B212B03E/libtatsu.xcframework.zip", checksum: "a0ba5e9896a607c6c0bec532431be8e959e213f7eb75f60b0fc55b2a872cfee0"),
        .binaryTarget(name: "libusbmuxd", url: "https://github.com/Lakr233/AppleMobileDeviceLibrary/releases/download/storage.F0707CEC-A990-4750-A934-D632B212B03E/libusbmuxd.xcframework.zip", checksum: "61cc4c3980b14e8747c2424c6440a085a9977a9f6d29312603814aab5d093bf2"),
    ]
)


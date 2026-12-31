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
        .binaryTarget(name: "libimobiledevice", url: "https://github.com/Lakr233/AppleMobileDeviceLibrary/releases/download/storage.352ECC50-2BD2-44F4-8058-054C5F44EC45/libimobiledevice.xcframework.zip", checksum: "8add0a7800952b44ca077c8b3be389ea89df1ea42fbd62802c2f1988b65c82f3"),
        .binaryTarget(name: "libimobiledevice_glue", url: "https://github.com/Lakr233/AppleMobileDeviceLibrary/releases/download/storage.352ECC50-2BD2-44F4-8058-054C5F44EC45/libimobiledevice_glue.xcframework.zip", checksum: "66cd97a8db2fd5373d6da85fd40d835572b5cc1a17693608b5be643425bdbe1a"),
        .binaryTarget(name: "libplist", url: "https://github.com/Lakr233/AppleMobileDeviceLibrary/releases/download/storage.352ECC50-2BD2-44F4-8058-054C5F44EC45/libplist.xcframework.zip", checksum: "f70a68972cdce391e6a555a0d96e0029814cd5f2ff875d9b4a9dc035ea15aaa3"),
        .binaryTarget(name: "libtatsu", url: "https://github.com/Lakr233/AppleMobileDeviceLibrary/releases/download/storage.352ECC50-2BD2-44F4-8058-054C5F44EC45/libtatsu.xcframework.zip", checksum: "1ad116cd4135c886cbb0e230dc30a368878b061cbfd8e34a0cb72960528ef64a"),
        .binaryTarget(name: "libusbmuxd", url: "https://github.com/Lakr233/AppleMobileDeviceLibrary/releases/download/storage.352ECC50-2BD2-44F4-8058-054C5F44EC45/libusbmuxd.xcframework.zip", checksum: "9786f516d7b746c1908684775510e712505b720c6baade222dca523fdb093e38"),
    ]
)


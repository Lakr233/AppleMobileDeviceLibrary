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
        .binaryTarget(name: "libimobiledevice", url: "https://github.com/Lakr233/AppleMobileDeviceLibrary/releases/download/storage.132CC263-2E62-4B60-B244-C848432FC561/libimobiledevice.xcframework.zip", checksum: "d2ebb9ee69f1380ac5b0439cd7a2b3509652786e18bdbfccd2118a3e2413f113"),
        .binaryTarget(name: "libimobiledevice_glue", url: "https://github.com/Lakr233/AppleMobileDeviceLibrary/releases/download/storage.132CC263-2E62-4B60-B244-C848432FC561/libimobiledevice_glue.xcframework.zip", checksum: "91dab1127bb02361df2f04f11439ca220a89a4fb8bb8a266a094c03f8f1db92e"),
        .binaryTarget(name: "libplist", url: "https://github.com/Lakr233/AppleMobileDeviceLibrary/releases/download/storage.132CC263-2E62-4B60-B244-C848432FC561/libplist.xcframework.zip", checksum: "32196e69dc6d18309a0de0b39255104ee403d474f4faae3f4337fba17defcaf6"),
        .binaryTarget(name: "libtatsu", url: "https://github.com/Lakr233/AppleMobileDeviceLibrary/releases/download/storage.132CC263-2E62-4B60-B244-C848432FC561/libtatsu.xcframework.zip", checksum: "9cb76a003537506a66a1cb82aaf18c2d85dc55c0da6b87de3491afd0cf9b9828"),
        .binaryTarget(name: "libusbmuxd", url: "https://github.com/Lakr233/AppleMobileDeviceLibrary/releases/download/storage.132CC263-2E62-4B60-B244-C848432FC561/libusbmuxd.xcframework.zip", checksum: "b728a5897db12eba2f1aadfd112f4145f42dce6c258e723c01f415a5410b4dd6"),
    ]
)


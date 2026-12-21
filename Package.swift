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
        .binaryTarget(name: "libimobiledevice", url: "https://github.com/Lakr233/AppleMobileDeviceLibrary/releases/download/storage.74C52137-E09D-4788-A6D0-69E8C9967B5D/libimobiledevice.xcframework.zip", checksum: "a81788d53ca71728f2913ed59e10bfcedcb613613d1f922a5eaa40dddf505fd4"),
        .binaryTarget(name: "libimobiledevice_glue", url: "https://github.com/Lakr233/AppleMobileDeviceLibrary/releases/download/storage.74C52137-E09D-4788-A6D0-69E8C9967B5D/libimobiledevice_glue.xcframework.zip", checksum: "c4cd5104a06b099ac293325d20376b747cdc71b6eeea2fb5d2203c452fcdb212"),
        .binaryTarget(name: "libplist", url: "https://github.com/Lakr233/AppleMobileDeviceLibrary/releases/download/storage.74C52137-E09D-4788-A6D0-69E8C9967B5D/libplist.xcframework.zip", checksum: "bd857959e157acc0bffd4cc2978b6d509a9aa24bf2d88eb5af555ceafe770342"),
        .binaryTarget(name: "libtatsu", url: "https://github.com/Lakr233/AppleMobileDeviceLibrary/releases/download/storage.74C52137-E09D-4788-A6D0-69E8C9967B5D/libtatsu.xcframework.zip", checksum: "aa792b98e4ae7cafab857a52199369203c086e3c0110e934ca52820a52dd8798"),
        .binaryTarget(name: "libusbmuxd", url: "https://github.com/Lakr233/AppleMobileDeviceLibrary/releases/download/storage.74C52137-E09D-4788-A6D0-69E8C9967B5D/libusbmuxd.xcframework.zip", checksum: "730e36dbd3a06754893a1ce8ce50e355e8f433dc958e792fa819e144a0862136"),
    ]
)


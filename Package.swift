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
        .binaryTarget(name: "libimobiledevice", url: "https://github.com/Lakr233/AppleMobileDeviceLibrary/releases/download/storage.52509516-4649-4BAC-8F57-3F6F4EB9DD23/libimobiledevice.xcframework.zip", checksum: "9ed3d44f039fa680242227089c7b47bc1f0be71f3ccc26b70638171417409155"),
        .binaryTarget(name: "libimobiledevice_glue", url: "https://github.com/Lakr233/AppleMobileDeviceLibrary/releases/download/storage.52509516-4649-4BAC-8F57-3F6F4EB9DD23/libimobiledevice_glue.xcframework.zip", checksum: "c283618fe4bae7cc40d7557cbdccdc53604b8c341c63f8c0668e209fe42294d1"),
        .binaryTarget(name: "libplist", url: "https://github.com/Lakr233/AppleMobileDeviceLibrary/releases/download/storage.52509516-4649-4BAC-8F57-3F6F4EB9DD23/libplist.xcframework.zip", checksum: "68301462d29f39c234998175a06999e5e2023ecd77845ee7fcc5bd24616c3bb5"),
        .binaryTarget(name: "libtatsu", url: "https://github.com/Lakr233/AppleMobileDeviceLibrary/releases/download/storage.52509516-4649-4BAC-8F57-3F6F4EB9DD23/libtatsu.xcframework.zip", checksum: "54c53cdb5e5b2570345e7db802bcc15bacd798b2011fe5ff989c94db1160a036"),
        .binaryTarget(name: "libusbmuxd", url: "https://github.com/Lakr233/AppleMobileDeviceLibrary/releases/download/storage.52509516-4649-4BAC-8F57-3F6F4EB9DD23/libusbmuxd.xcframework.zip", checksum: "50d98f3b58482bb64d0c9e060fd2b49da066c9cd0be66a4e17ab163138c85bcb"),
    ]
)


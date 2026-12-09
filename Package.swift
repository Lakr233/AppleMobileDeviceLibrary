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
        .binaryTarget(name: "libimobiledevice", url: "https://github.com/Lakr233/AppleMobileDeviceLibrary/releases/download/storage.5CDAE204-CAB6-4C8B-84CE-7C711EBEA215/libimobiledevice.xcframework.zip", checksum: "042425894abe5ec3a60344834e570fce7e528909c36d83ecc594bbdc49a01228"),
        .binaryTarget(name: "libimobiledevice_glue", url: "https://github.com/Lakr233/AppleMobileDeviceLibrary/releases/download/storage.5CDAE204-CAB6-4C8B-84CE-7C711EBEA215/libimobiledevice_glue.xcframework.zip", checksum: "8ceaa7b9b3b9a6065bf5c1de38519225caa2bad642386b1ea80996675acd106a"),
        .binaryTarget(name: "libplist", url: "https://github.com/Lakr233/AppleMobileDeviceLibrary/releases/download/storage.5CDAE204-CAB6-4C8B-84CE-7C711EBEA215/libplist.xcframework.zip", checksum: "a9b1a9ea86f359e8eb2e31d41095894c257e4794d6d548a26b86bce7d27cfc3a"),
        .binaryTarget(name: "libtatsu", url: "https://github.com/Lakr233/AppleMobileDeviceLibrary/releases/download/storage.5CDAE204-CAB6-4C8B-84CE-7C711EBEA215/libtatsu.xcframework.zip", checksum: "598620119d191250065a63aa980ccb94e82fbe4d98f2e830d7ac84563ed45f1e"),
        .binaryTarget(name: "libusbmuxd", url: "https://github.com/Lakr233/AppleMobileDeviceLibrary/releases/download/storage.5CDAE204-CAB6-4C8B-84CE-7C711EBEA215/libusbmuxd.xcframework.zip", checksum: "5e4bf768c14e422964a2121d0aeab570bcd81260254da3e30eccb7437b3aec92"),
    ]
)


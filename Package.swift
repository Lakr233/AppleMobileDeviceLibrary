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
        .binaryTarget(name: "libimobiledevice", url: "https://github.com/Lakr233/AppleMobileDeviceLibrary/releases/download/storage.2536E7A7-D233-47F9-A77E-E8D504229767/libimobiledevice.xcframework.zip", checksum: "77eaefba01ef2ac64f00b8264b543b2550bbe2ca7a8eb635656cbf05ec0fed1b"),
        .binaryTarget(name: "libimobiledevice_glue", url: "https://github.com/Lakr233/AppleMobileDeviceLibrary/releases/download/storage.2536E7A7-D233-47F9-A77E-E8D504229767/libimobiledevice_glue.xcframework.zip", checksum: "61f8080ee6657c5322cd301025c2069c34baca3b4ace2f26ddcb687a90e23012"),
        .binaryTarget(name: "libplist", url: "https://github.com/Lakr233/AppleMobileDeviceLibrary/releases/download/storage.2536E7A7-D233-47F9-A77E-E8D504229767/libplist.xcframework.zip", checksum: "f06c84f40142a7a638aecabd25358f587d75e77d8b089127e5c1d749b5ba6297"),
        .binaryTarget(name: "libtatsu", url: "https://github.com/Lakr233/AppleMobileDeviceLibrary/releases/download/storage.2536E7A7-D233-47F9-A77E-E8D504229767/libtatsu.xcframework.zip", checksum: "db16ea19666ecce3288a3e7bfd1d095de878adf65a086f4df3918ca56890ef3d"),
        .binaryTarget(name: "libusbmuxd", url: "https://github.com/Lakr233/AppleMobileDeviceLibrary/releases/download/storage.2536E7A7-D233-47F9-A77E-E8D504229767/libusbmuxd.xcframework.zip", checksum: "c4e96861cc5c05205ff90ef936516fd6c3eeb94ca482af07dfc3c3684b3863cf"),
    ]
)


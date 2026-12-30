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
        .binaryTarget(name: "libimobiledevice", url: "https://github.com/Lakr233/AppleMobileDeviceLibrary/releases/download/storage.065F4116-B579-47F3-AEB5-36C6A4FCF839/libimobiledevice.xcframework.zip", checksum: "9d694796f9fcba80f839d0e9b5b78b3426fdbf87dd289d68d35f0bdb4b0a902f"),
        .binaryTarget(name: "libimobiledevice_glue", url: "https://github.com/Lakr233/AppleMobileDeviceLibrary/releases/download/storage.065F4116-B579-47F3-AEB5-36C6A4FCF839/libimobiledevice_glue.xcframework.zip", checksum: "2c4fc860ee8eb3f84a211e682d209b2d3eee263f766fb2cdc8ce96c5f3fe3c36"),
        .binaryTarget(name: "libplist", url: "https://github.com/Lakr233/AppleMobileDeviceLibrary/releases/download/storage.065F4116-B579-47F3-AEB5-36C6A4FCF839/libplist.xcframework.zip", checksum: "185c4ba30f9fa12ea63a61da528b9a0457bf4fa7180dc89c4130b6857c7ecca0"),
        .binaryTarget(name: "libtatsu", url: "https://github.com/Lakr233/AppleMobileDeviceLibrary/releases/download/storage.065F4116-B579-47F3-AEB5-36C6A4FCF839/libtatsu.xcframework.zip", checksum: "8d09d8c56d0c4763675921fbf0c60a2d549097ed432a7e7861c9456455d8327b"),
        .binaryTarget(name: "libusbmuxd", url: "https://github.com/Lakr233/AppleMobileDeviceLibrary/releases/download/storage.065F4116-B579-47F3-AEB5-36C6A4FCF839/libusbmuxd.xcframework.zip", checksum: "f9700230e1fbf128c2be12f60d4a37c9150165fedcdc59c239834fb44c33281b"),
    ]
)


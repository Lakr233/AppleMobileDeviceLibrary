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
        .binaryTarget(name: "libimobiledevice", url: "https://github.com/Lakr233/AppleMobileDeviceLibrary/releases/download/storage.730248C7-B39F-492F-8564-FBB7BB9C8C6F/libimobiledevice.xcframework.zip", checksum: "d239ed06dddfd067d87c1b2d640993859ff1364e3fcbc5d7725d4b6ad38a3413"),
        .binaryTarget(name: "libimobiledevice_glue", url: "https://github.com/Lakr233/AppleMobileDeviceLibrary/releases/download/storage.730248C7-B39F-492F-8564-FBB7BB9C8C6F/libimobiledevice_glue.xcframework.zip", checksum: "125b5eb846106db344a856674e1707514ae0e12c0239851d7a929fcc20e0828e"),
        .binaryTarget(name: "libplist", url: "https://github.com/Lakr233/AppleMobileDeviceLibrary/releases/download/storage.730248C7-B39F-492F-8564-FBB7BB9C8C6F/libplist.xcframework.zip", checksum: "6cff0526f610f02bdaa1bcced4755892c6813e65e0b4f46db53195b45acc3715"),
        .binaryTarget(name: "libtatsu", url: "https://github.com/Lakr233/AppleMobileDeviceLibrary/releases/download/storage.730248C7-B39F-492F-8564-FBB7BB9C8C6F/libtatsu.xcframework.zip", checksum: "4dab665d5785ca01cfd3628a69784bf3698e96ee4a75c28f6ddf44e8def0ae43"),
        .binaryTarget(name: "libusbmuxd", url: "https://github.com/Lakr233/AppleMobileDeviceLibrary/releases/download/storage.730248C7-B39F-492F-8564-FBB7BB9C8C6F/libusbmuxd.xcframework.zip", checksum: "85ec2d86ba86cc8dcde32526ba9e994f26f127b50da23894cf9193049b530dd7"),
    ]
)


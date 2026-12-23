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
        .binaryTarget(name: "libimobiledevice", url: "https://github.com/Lakr233/AppleMobileDeviceLibrary/releases/download/storage.2ABC9A1F-2A74-4EFA-B65A-6EE25ABEAF8D/libimobiledevice.xcframework.zip", checksum: "f7b7171049af50e8e1654b167c8a6d886ade0ec6100752752e18e054925814ae"),
        .binaryTarget(name: "libimobiledevice_glue", url: "https://github.com/Lakr233/AppleMobileDeviceLibrary/releases/download/storage.2ABC9A1F-2A74-4EFA-B65A-6EE25ABEAF8D/libimobiledevice_glue.xcframework.zip", checksum: "30d3cd2b2cb55fc751c0c79dfaa784bc2d1c0c511a01931833e5fcf208ee90a6"),
        .binaryTarget(name: "libplist", url: "https://github.com/Lakr233/AppleMobileDeviceLibrary/releases/download/storage.2ABC9A1F-2A74-4EFA-B65A-6EE25ABEAF8D/libplist.xcframework.zip", checksum: "17faedcd325a159edbbd5ca7a0d69044de91a0510bffcd051e367804a0f4d51a"),
        .binaryTarget(name: "libtatsu", url: "https://github.com/Lakr233/AppleMobileDeviceLibrary/releases/download/storage.2ABC9A1F-2A74-4EFA-B65A-6EE25ABEAF8D/libtatsu.xcframework.zip", checksum: "0e3c6de27022c7ef12ebf7b732cba61753ef1f2bb5e02c56193faad50b1fd3b6"),
        .binaryTarget(name: "libusbmuxd", url: "https://github.com/Lakr233/AppleMobileDeviceLibrary/releases/download/storage.2ABC9A1F-2A74-4EFA-B65A-6EE25ABEAF8D/libusbmuxd.xcframework.zip", checksum: "6fa5a373aee665c6445df6faa7d8c1e4e89c5b884d9db020b20a3b54d4c66eeb"),
    ]
)


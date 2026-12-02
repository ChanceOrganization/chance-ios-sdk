// swift-tools-version: 5.9
// The Chance SDK for iOS, as compiled frameworks. Written at each release, with the
// checksum of each framework's download: don't edit it by hand.
import PackageDescription

let version = "1.1.0"
let base = "https://github.com/ChanceOrganization/chance-ios-sdk/releases/download/\(version)"

func framework(_ name: String, _ checksum: String) -> Target {
    .binaryTarget(name: name, url: "\(base)/\(name).xcframework.zip", checksum: checksum)
}

// Every product needs these two.
let shared = ["ChanceWeb", "ChanceAnalytics"]

let package = Package(
    name: "ChanceSDK",
    platforms: [.iOS(.v17)],
    products: [
        .library(name: "ChanceSDK", targets: ["ChanceSDK", "ChanceAuth", "ChanceContactSync"] + shared),
        .library(name: "ChanceClipSDK", targets: ["ChanceClipSDK"] + shared),
        .library(name: "ChanceLocation", targets: ["ChanceLocation"] + shared),
    ],
    targets: [
        framework("ChanceSDK", "23fb8d08b784c59c5a666664f941ca44097cfbf803040a5732c4c73f2656a4d3"),
        framework("ChanceClipSDK", "306f2bf67593f994807fb7ab029cd0f5f92b051b2d9c858603308fd180bfd63d"),
        framework("ChanceLocation", "e3aaf968a011278f9383d4313296cf9b41d3ba592778695c767aa4918b7d202d"),
        framework("ChanceWeb", "f29ccf301f5de7cea62965813a4d29e5be3c91c3475b2a8e413c8b53bbb35a5c"),
        framework("ChanceAnalytics", "2af5f1574db54e68e3d43617f835ba952c684aa38000297088e42025fad38d74"),
        framework("ChanceAuth", "61b0d098a3c585146a34a5f2a8dfe3a908f0d73136ae6c7dee6637c19c78dd8d"),
        framework("ChanceContactSync", "d6d659e5526b8fbe90411f249f109974ab0c32ad7678fc0881fa1db85bd28f38"),
    ]
)

// swift-tools-version: 5.9
// The Chance SDK for iOS, as compiled frameworks. Written at each release, with the
// checksum of each framework's download: don't edit it by hand.
import PackageDescription

let version = "1.1.1"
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
        framework("ChanceSDK", "38717c7bfe661918f95b8fe9591b1b176a45b198e963c8fcfc97aa8661bff035"),
        framework("ChanceClipSDK", "8054a4fdb8dacbea4ade805ebdf8afdabb71ea1b0c2af7fce13135c463663b19"),
        framework("ChanceLocation", "7cad61b068bba00242f935231f8bd3362a0bbee966825bac06fe092123da932f"),
        framework("ChanceWeb", "b5d8c995b9a49fd29291257b163e4fcaf7b0d24ceb3cbbfbe804b192ae61042c"),
        framework("ChanceAnalytics", "4d99a61799b11593e59f4120246e1692fd955c4f6855ab493fbb0bd41bb4571f"),
        framework("ChanceAuth", "40a56314f0ccf711f2fa014e069e09be3d5958d0211141a703ad3d504734543d"),
        framework("ChanceContactSync", "10881d8336aa052d32e6e69dfdc113a116031c2dea41191c4c332d02fd0d94b1"),
    ]
)

// swift-tools-version: 5.9
// The Chance SDK for iOS, as compiled frameworks. Written at each release, with the
// checksum of each framework's download: don't edit it by hand.
import PackageDescription

let version = "1.2.0"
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
        framework("ChanceSDK", "ddd6e34e8c843de2d5e9be46d83208ce833186a8646ec36bd8d5e777732685e3"),
        framework("ChanceClipSDK", "ae0aea47ce22ccf2f0a2e26d93e7e2990e9138191e9b4a8fee06161a506311a6"),
        framework("ChanceLocation", "3f2455f5bc1a4795804d0904e194acd496aea26afce431c28e679d1e1016e38c"),
        framework("ChanceWeb", "b887570b316b3c8b1ae61adbf9c68c0f5313720f4dfb8f0dbb68b0ac643c6912"),
        framework("ChanceAnalytics", "8f8fb4773b1558acd7ca43414b70fde293fce13aec046d18f045248493272fef"),
        framework("ChanceAuth", "bc9eb81d3c5a4f23b94db2c79896e51ee5cd7d4d559e40eec8a0c7443ea240c9"),
        framework("ChanceContactSync", "85e6a30078046e3d6e200ae7f14f994cc1ce674500768482e5c58df67bd6663a"),
    ]
)

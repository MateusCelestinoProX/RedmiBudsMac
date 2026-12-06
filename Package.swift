// swift-tools-version: 5.9
import PackageDescription

let package = Package(
    name: "RedmiBudsMac",
    platforms: [
        .macOS(.v14)
    ],
    products: [
        .executable(name: "RedmiBudsMac", targets: ["RedmiBudsMac"])
    ],
    targets: [
        .executableTarget(
            name: "RedmiBudsMac",
            resources: [
                .copy("Resources/BinauralBg")
            ],
            linkerSettings: [
                .linkedFramework("IOBluetooth"),
                .linkedFramework("CoreAudio"),
                .linkedFramework("WebKit")
            ]
        )
    ]
)

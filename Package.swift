// swift-tools-version:5.7
import PackageDescription

func remoteBinary(_ name: String, url: String, checksum: String) -> Target {
    .binaryTarget(
        name: name,
        url: url,
        checksum: checksum
    )
}

let commonLinkerSettings: [LinkerSetting] = [
    .linkedFramework("SystemConfiguration"),
    .linkedFramework("AVFoundation"),
    .linkedFramework("CoreTelephony"),
    .linkedFramework("AudioToolbox"),
    .linkedFramework("CoreMedia"),
    .linkedFramework("VideoToolbox"),
    .linkedLibrary("sqlite3"),
    .linkedLibrary("z"),
    .linkedLibrary("c++"),
    .linkedLibrary("resolv"),
]

let package = Package(
    name: "NIMSDK",
    platforms: [
        .iOS(.v12)
    ],
    products: [
        .library(name: "NIMSDK", targets: ["NIMSDK_NOS"]),
        .library(name: "NOS", targets: ["NIMSDK_NOS"]),
        .library(name: "FCS", targets: ["NIMSDK_FCS"]),
        .library(name: "BASE", targets: ["NIMSDK_BASE"]),
        .library(name: "QChat", targets: ["NIMSDK_QChat"]),
    ],
    targets: [
        .target(
            name: "NIMSDK_NOS",
            dependencies: [
                "NIMSDK",
                "NIMSocketRocket",
                "NIMQuic",
                "NIMAVChat",
                "NIMFtsDB",
                "NMC",
                "NMCBasicModuleFramework",
                "NIMHA"
            ],
            path: "Sources/NOS",
            linkerSettings: commonLinkerSettings
        ),
        .target(
            name: "NIMSDK_FCS",
            dependencies: [
                "NIMSDK",
                "NIMSocketRocket",
                "NIMQuic",
                "NIMAVChat",
                "NIMFtsDB",
                "NMC",
                "NMCBasicModuleFramework",
                "NIMHA",
                "NIMAWSCore",
                "NIMAWSS3"
            ],
            path: "Sources/FCS",
            linkerSettings: commonLinkerSettings
        ),
        .target(
            name: "NIMSDK_BASE",
            dependencies: [
                "NIMSDK",
                "NIMSocketRocket",
                "NIMQuic",
                "NIMAVChat",
                "NMC",
                "NMCBasicModuleFramework",
                "NIMHA"
            ],
            path: "Sources/BASE",
            linkerSettings: commonLinkerSettings
        ),
        .target(
            name: "NIMSDK_QChat",
            dependencies: [
                "NIMQChat"
            ],
            path: "Sources/QChat",
            linkerSettings: commonLinkerSettings
        ),
        remoteBinary("NIMSDK", url: "https://yx-web-nosdn.netease.im/package/1795423293383/NIM_iOS_SDK_v9.21.19_a0bb472/NIMSDK.xcframework.zip", checksum: "5e9d91931eb9623a7dc483cd7d3a81cb281026319036b67d313782a3ee882ccb"),
        remoteBinary("NIMSocketRocket", url: "https://yx-web-nosdn.netease.im/package/1795423293383/NIM_iOS_SDK_v9.21.19_a0bb472/NIMSocketRocket.xcframework.zip", checksum: "09d59be96d7b97fd9c61a175d531f94717955f699cee01a60b007b180d88718f"),
        remoteBinary("NIMQuic", url: "https://yx-web-nosdn.netease.im/package/1795423293383/NIM_iOS_SDK_v9.21.19_a0bb472/NIMQuic.xcframework.zip", checksum: "61921bfa4bf2b2ec3f23fae0b258687548cf532315bb95ebb7f0276e32d09a74"),
        remoteBinary("NIMAVChat", url: "https://yx-web-nosdn.netease.im/package/1795423293383/NIM_iOS_SDK_v9.21.19_a0bb472/NIMAVChat.xcframework.zip", checksum: "79d20b9c9d06637965ab0b53c1bab2ae03b3d98215b222a0edbe962ddf76467b"),
        remoteBinary("NIMFtsDB", url: "https://yx-web-nosdn.netease.im/package/1795423293383/NIM_iOS_SDK_v9.21.19_a0bb472/NIMFtsDB.xcframework.zip", checksum: "857e6128537884177107c383591686951dd5fa4a4e1a84791bdf4045a1209d67"),
        remoteBinary("NMC", url: "https://yx-web-nosdn.netease.im/package/1795423293383/NIM_iOS_SDK_v9.21.19_a0bb472/NMC.xcframework.zip", checksum: "19f60d4058bda47f561f3ce5dcdf16ea5ed20fbde668c4faaa69ade4b73ecfa8"),
        remoteBinary("NMCBasicModuleFramework", url: "https://yx-web-nosdn.netease.im/package/1795423293383/NIM_iOS_SDK_v9.21.19_a0bb472/NMCBasicModuleFramework.xcframework.zip", checksum: "8437e267779ebb0c44dcfc4ca38e60af935d4c124698391031ec51410908a2f0"),
        remoteBinary("NIMHA", url: "https://yx-web-nosdn.netease.im/package/1795423293383/NIM_iOS_SDK_v9.21.19_a0bb472/NIMHA.xcframework.zip", checksum: "cf4f49a2adcb0d3656a7232215f08068e8855ad9a833f162af64a06af2cefb88"),
        remoteBinary("NIMAWSCore", url: "https://yx-web-nosdn.netease.im/package/1795423293383/NIM_iOS_SDK_v9.21.19_a0bb472/NIMAWSCore.xcframework.zip", checksum: "0e38bda0496d5d2187dbca99d6052d6622831c88894388bf13d4944b032fe217"),
        remoteBinary("NIMAWSS3", url: "https://yx-web-nosdn.netease.im/package/1795423293383/NIM_iOS_SDK_v9.21.19_a0bb472/NIMAWSS3.xcframework.zip", checksum: "cd87612b03bb11bab39553c78752e508c4fab8378bbded30b144463381510018"),
        remoteBinary("NIMQChat", url: "https://yx-web-nosdn.netease.im/package/1795423293383/NIM_iOS_SDK_v9.21.19_a0bb472/NIMQChat.xcframework.zip", checksum: "6043e8679153120f676d7d44abf9a3ba3f2a2bae304aade5694266c95d457985"),
    ]
)

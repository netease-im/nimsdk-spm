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
        remoteBinary("NIMSDK", url: "https://yx-web-nosdn.netease.im/package/1796371102958/NIM_iOS_SDK_v9.21.20_43a881e/NIMSDK.xcframework.zip", checksum: "e589a751b4b575c65c3649014a667b4f17323703b4978013ecc73b4ea2ee10fd"),
        remoteBinary("NIMSocketRocket", url: "https://yx-web-nosdn.netease.im/package/1796371102958/NIM_iOS_SDK_v9.21.20_43a881e/NIMSocketRocket.xcframework.zip", checksum: "3b396a8741ddec3bc10c8050b57373e3bfc82e5ad96e8e97887a6b9b72aa7ec8"),
        remoteBinary("NIMQuic", url: "https://yx-web-nosdn.netease.im/package/1796371102958/NIM_iOS_SDK_v9.21.20_43a881e/NIMQuic.xcframework.zip", checksum: "ac398fbbe74d65dbd3e69545b45b34ed9d6152a22efc5d545e43164d22492970"),
        remoteBinary("NIMAVChat", url: "https://yx-web-nosdn.netease.im/package/1796371102958/NIM_iOS_SDK_v9.21.20_43a881e/NIMAVChat.xcframework.zip", checksum: "72f79a3a39e97c0775bb0d92918a64847d82864a128a8d58b5957121c38195d4"),
        remoteBinary("NIMFtsDB", url: "https://yx-web-nosdn.netease.im/package/1796371102958/NIM_iOS_SDK_v9.21.20_43a881e/NIMFtsDB.xcframework.zip", checksum: "95088279859ba2a3c99e82121fae43e40e00ea00273b98ffd51796e1e0cbbbac"),
        remoteBinary("NMC", url: "https://yx-web-nosdn.netease.im/package/1796371102958/NIM_iOS_SDK_v9.21.20_43a881e/NMC.xcframework.zip", checksum: "461a95871dc3f704118f1c01f95ec7e4e46d5be7c2ef0b4d9f16afd49eba8bc1"),
        remoteBinary("NMCBasicModuleFramework", url: "https://yx-web-nosdn.netease.im/package/1796371102958/NIM_iOS_SDK_v9.21.20_43a881e/NMCBasicModuleFramework.xcframework.zip", checksum: "928a5b0067f5804ff9abc7d7619f09c0c95d0a3d237478fde8edeaec4f82a2fb"),
        remoteBinary("NIMHA", url: "https://yx-web-nosdn.netease.im/package/1796371102958/NIM_iOS_SDK_v9.21.20_43a881e/NIMHA.xcframework.zip", checksum: "0cfaf84054802fe6734bc277bd323f649b77fc25fe267e719b1e32c3d016eb9e"),
        remoteBinary("NIMAWSCore", url: "https://yx-web-nosdn.netease.im/package/1796371102958/NIM_iOS_SDK_v9.21.20_43a881e/NIMAWSCore.xcframework.zip", checksum: "5ff3fa1ce2f323f67330d239c8e37ad55741d15d0207f79f14ff86dc64015e21"),
        remoteBinary("NIMAWSS3", url: "https://yx-web-nosdn.netease.im/package/1796371102958/NIM_iOS_SDK_v9.21.20_43a881e/NIMAWSS3.xcframework.zip", checksum: "2276cffa73aa506230aef7e56ad0a8cac550849255dfa4b3d3bb4aff6fc266ee"),
        remoteBinary("NIMQChat", url: "https://yx-web-nosdn.netease.im/package/1796371102958/NIM_iOS_SDK_v9.21.20_43a881e/NIMQChat.xcframework.zip", checksum: "837c2d5f3a9c36695018e0c1c874ff7dd70a8104820cfadba1de6f95d1b5825f"),
    ]
)

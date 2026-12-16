// swift-tools-version: 5.9
import PackageDescription
let package = Package(
    name: "AdMixerMediation",
    platforms: [.iOS(.v13)],
    products: [
        .library(
            name: "AdMixerMediation",
            targets: ["iOS_SSP_Mediation_SPM"]),
    ],
    dependencies: [
        // nap mx Core(AdMixer) 최소 버전
        .package(
            url: "https://github.com/Nasmedia-Tech/iOS-SSP-SPM.git",
            from: "1.5.1"
        )
    ],
    targets: [
        .binaryTarget(
            name: "AdMixerMediationBinary",
            url: "https://github.com/Nasmedia-Tech/iOS-SSP-Mediation-SPM/releases/download/2.7.0/AdMixerMediation2.7.0.xcframework.zip",
            checksum: "eb16e9d8f372486ec0d9badd8cf44656ebfec1608a8683387a16236408a53cef"
        ),
        .target(
            name: "iOS_SSP_Mediation_SPM",
            dependencies: [
                "AdMixerMediationBinary",
                .product(name: "AdMixer", package: "ios-ssp-spm")
            ],
            path: "Sources/iOS-SSP-Mediation-SPM"
        )
    ]
)

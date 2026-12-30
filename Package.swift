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
            url: "https://github.com/Nasmedia-Tech/iOS-SSP-Mediation-SPM/releases/download/2.8.0/AdMixerMediation2.8.0.xcframework.zip",
            checksum: "e2d3d79eb60c0c75296d458c06b09d1f0461696731eda72a9cc0015ee4a0dcb9"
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

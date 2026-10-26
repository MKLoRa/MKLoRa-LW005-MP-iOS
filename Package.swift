// swift-tools-version:6.0
import PackageDescription

let package = Package(
    name: "MKLoRaWAN-MP",
    platforms: [
        .iOS(.v18)
    ],
    products: [
        .library(name: "MKLoRaWAN-MPSDK", targets: ["MKLoRaWAN-MPSDK"]),
        .library(name: "MKLoRaWAN-MP", targets: ["MKLoRaWAN-MP"]),
    ],
    dependencies: [
        .package(url: "https://github.com/MOKO-iOS-Base-Library/MKBaseModuleLibrary.git", from: "2.2.19"),
        .package(url: "https://github.com/MOKO-iOS-Base-Library/MKBaseBleModule.git", from: "1.1.6"),
        .package(url: "https://github.com/MOKO-iOS-Base-Library/MKCustomUIModule.git", from: "2.1.17"),
        .package(url: "https://github.com/nordicsemi/IOS-DFU-Library.git", from: "4.17.0"),
        .package(url: "git@120.27.8.241:MokoTest/MKIoTDM_iOS.git", from: "0.1.9"),
    ],
    targets: [
        .target(
            name: "MKLoRaWAN-MPSDK",
            dependencies: ["MKBaseBleModule"],
            path: "MKLoRaWAN-MP/Classes/SDK",
            publicHeadersPath: ".",
            linkerSettings: [.linkedFramework("CoreBluetooth")]
        ),
        .target(
            name: "MKLoRaWAN-MP",
            dependencies: [
                "MKLoRaWAN-MPSDK",
                "MKBaseBleModule",
                "MKBaseModuleLibrary",
                "MKCustomUIModule",
                .product(name: "NordicDFU", package: "ios-dfu-library"),
                .product(name: "MKIotDMApp", package: "mkiotdm_ios"),
            ],
            path: "MKLoRaWAN-MP",
            exclude: ["Classes/SDK"],
            sources: ["Classes"],
            resources: [.process("Assets")],
            publicHeadersPath: "Classes/PublicHeaders",
            cSettings: [
                .headerSearchPath("Classes/CTMediator"),
                .headerSearchPath("Classes/ConnectModule"),
                .headerSearchPath("Classes/SDK"),
                .headerSearchPath("Classes/Target"),
                .headerSearchPath("Classes/Expand/Defines"),
                .headerSearchPath("Classes/Expand/Cell/TextButtonCell"),
                .headerSearchPath("Classes/Functions/AboutPage/Controller"),
                .headerSearchPath("Classes/Functions/BleSettingPage/Controller"),
                .headerSearchPath("Classes/Functions/BleSettingPage/Model"),
                .headerSearchPath("Classes/Functions/BleSettingPage/View"),
                .headerSearchPath("Classes/Functions/CountDownSettingsPage/Controller"),
                .headerSearchPath("Classes/Functions/CountDownSettingsPage/Model"),
                .headerSearchPath("Classes/Functions/DeviceInfoPage/Controller"),
                .headerSearchPath("Classes/Functions/DeviceInfoPage/Model"),
                .headerSearchPath("Classes/Functions/DeviceSettingPage/Controller"),
                .headerSearchPath("Classes/Functions/DeviceSettingPage/Model"),
                .headerSearchPath("Classes/Functions/ElectricitySettingsPage/Controller"),
                .headerSearchPath("Classes/Functions/EnergySettingsPage/Controller"),
                .headerSearchPath("Classes/Functions/EnergySettingsPage/Model"),
                .headerSearchPath("Classes/Functions/GeneralPage/Controller"),
                .headerSearchPath("Classes/Functions/IndicatorColorPage/Controller"),
                .headerSearchPath("Classes/Functions/IndicatorColorPage/Model"),
                .headerSearchPath("Classes/Functions/IndicatorColorPage/View"),
                .headerSearchPath("Classes/Functions/LEDSettingsPage/Controller"),
                .headerSearchPath("Classes/Functions/LEDSettingsPage/Model"),
                .headerSearchPath("Classes/Functions/LoRaApplicationPage/Controller"),
                .headerSearchPath("Classes/Functions/LoRaApplicationPage/Model"),
                .headerSearchPath("Classes/Functions/LoRaPage/Controller"),
                .headerSearchPath("Classes/Functions/LoRaPage/Model"),
                .headerSearchPath("Classes/Functions/LoRaSettingPage/Controller"),
                .headerSearchPath("Classes/Functions/LoRaSettingPage/Model"),
                .headerSearchPath("Classes/Functions/LoRaSettingPage/View"),
                .headerSearchPath("Classes/Functions/LoadStatusPage/Controller"),
                .headerSearchPath("Classes/Functions/LoadStatusPage/Model"),
                .headerSearchPath("Classes/Functions/LoadStatusPage/View"),
                .headerSearchPath("Classes/Functions/OverProtectionPage/Controller"),
                .headerSearchPath("Classes/Functions/OverProtectionPage/Model"),
                .headerSearchPath("Classes/Functions/ProtectionSettingsPage/Controller"),
                .headerSearchPath("Classes/Functions/ScanPage/Controller"),
                .headerSearchPath("Classes/Functions/ScanPage/Model"),
                .headerSearchPath("Classes/Functions/ScanPage/View"),
                .headerSearchPath("Classes/Functions/SwitchSettingsPage/Controller"),
                .headerSearchPath("Classes/Functions/SwitchSettingsPage/Model"),
                .headerSearchPath("Classes/Functions/TabBarPage/Controller"),
                .headerSearchPath("Classes/Functions/UpdatePage/Controller"),
                .headerSearchPath("Classes/Functions/UpdatePage/Model"),
            ],
            linkerSettings: [
                .linkedFramework("UIKit"),
                .linkedFramework("CoreBluetooth"),
            ]
        )
    ]
)

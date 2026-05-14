// swift-tools-version: 5.9
import PackageDescription

let package = Package(
    name: "WeatherHolidayBar",
    platforms: [
        .macOS(.v14)
    ],
    products: [
        .executable(
            name: "WeatherHolidayBar",
            targets: ["WeatherHolidayBar"]
        )
    ],
    targets: [
        .executableTarget(
            name: "WeatherHolidayBar",
            path: "WeatherHolidayBar"
        )
    ]
)

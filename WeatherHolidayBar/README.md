# WeatherHolidayBar - macOS 天气和节假日菜单栏应用

这是一个用 Swift 开发的 macOS 菜单栏应用，可以显示当前日期、天气信息以及全年节假日分布。

## 功能特性

### 菜单栏显示
- 显示当前日期（格式：MM/dd）
- 显示当前天气图标
- 点击菜单栏图标弹出详情面板

### 天气详情
- 大号天气图标显示
- 温度显示
- 天气状况描述
- 湿度和风速信息
- 刷新天气按钮

### 节假日功能
- 全年12个月份的节假日分布概览
- 即将到来的节假日列表
- 显示节假日名称、日期和假期天数

## 项目结构

```
WeatherHolidayBar/
├── WeatherHolidayBar/
│   ├── AppDelegate.swift      # 应用入口和菜单栏管理
│   ├── ContentView.swift      # 主视图和UI组件
│   ├── WeatherManager.swift   # 天气数据管理
│   ├── HolidayManager.swift   # 节假日数据管理
│   └── Info.plist             # 应用配置
└── WeatherHolidayBar.xcodeproj/
    └── project.pbxproj        # Xcode项目配置
```

## 系统要求

- macOS 14.0 或更高版本
- Xcode 15.0 或更高版本
- Swift 5.0

## 如何运行

1. 打开 Xcode
2. 双击 `WeatherHolidayBar.xcodeproj` 打开项目
3. 选择目标设备为 "My Mac"
4. 点击运行按钮（或按 Cmd+R）

## 注意事项

- 应用运行后不会在 Dock 中显示图标，只在菜单栏显示
- 天气数据目前使用模拟数据，如需真实天气数据可以集成天气 API
- 节假日数据为固定的中国法定节假日，可以根据需要修改 `HolidayManager.swift` 中的数据

## 扩展建议

- 集成真实天气 API（如 OpenWeatherMap、和风天气等）
- 添加位置自动获取功能
- 支持更多国家/地区的节假日
- 添加天气预警通知
- 支持自定义城市选择

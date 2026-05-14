import Foundation
import Combine

class WeatherManager: ObservableObject {
    @Published var currentWeather: String?
    @Published var temperature: String?
    @Published var humidity: String?
    @Published var windSpeed: String?
    @Published var description: String?
    
    func fetchWeather() {
        let weatherConditions = ["☀️", "⛅️", "🌤", "🌥", "☁️", "🌧", "⛈", "❄️"]
        let descriptions = ["晴朗", "多云", "少云", "阴天", "有雨", "雷雨", "小雪", "大雪"]
        
        let randomIndex = Int.random(in: 0..<weatherConditions.count)
        let randomTemp = Int.random(in: -10...35)
        
        DispatchQueue.main.async {
            self.currentWeather = weatherConditions[randomIndex]
            self.temperature = "\(randomTemp)°C"
            self.humidity = "\(Int.random(in: 30...90))%"
            self.windSpeed = "\(Int.random(in: 0...30)) km/h"
            self.description = descriptions[randomIndex]
            
            NotificationCenter.default.post(name: NSNotification.Name("WeatherUpdated"), object: nil)
        }
    }
}

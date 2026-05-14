import SwiftUI

struct ContentView: View {
    @ObservedObject var weatherManager: WeatherManager
    @ObservedObject var holidayManager: HolidayManager
    @State private var selectedTab = 0
    
    var body: some View {
        VStack(spacing: 0) {
            Picker("选择", selection: $selectedTab) {
                Text("天气").tag(0)
                Text("节假日").tag(1)
            }
            .pickerStyle(SegmentedPickerStyle())
            .padding()
            
            if selectedTab == 0 {
                WeatherView(weatherManager: weatherManager)
            } else {
                HolidayView(holidayManager: holidayManager)
            }
            
            Spacer()
        }
        .frame(width: 400, height: 500)
    }
}

struct WeatherView: View {
    @ObservedObject var weatherManager: WeatherManager
    
    var body: some View {
        VStack(spacing: 20) {
            if let weather = weatherManager.currentWeather {
                Text(weather)
                    .font(.system(size: 80))
            }
            
            if let temp = weatherManager.temperature {
                Text(temp)
                    .font(.system(size: 36, weight: .bold))
            }
            
            if let desc = weatherManager.description {
                Text(desc)
                    .font(.title2)
                    .foregroundColor(.secondary)
            }
            
            Divider()
            
            HStack(spacing: 30) {
                VStack {
                    Image(systemName: "humidity")
                        .font(.title)
                    Text(weatherManager.humidity ?? "--")
                        .font(.caption)
                }
                
                VStack {
                    Image(systemName: "wind")
                        .font(.title)
                    Text(weatherManager.windSpeed ?? "--")
                        .font(.caption)
                }
            }
            .padding()
            
            Button(action: {
                weatherManager.fetchWeather()
            }) {
                Label("刷新天气", systemImage: "arrow.clockwise")
            }
            .buttonStyle(.borderedProminent)
        }
        .padding()
    }
}

struct HolidayView: View {
    @ObservedObject var holidayManager: HolidayManager
    
    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 15) {
                Text("全年节假日分布")
                    .font(.headline)
                    .padding(.horizontal)
                
                HolidayCalendarView(holidayManager: holidayManager)
                    .padding(.horizontal)
                
                Divider()
                
                Text("即将到来的节假日")
                    .font(.headline)
                    .padding(.horizontal)
                
                ForEach(holidayManager.upcomingHolidays.prefix(3)) { holiday in
                    HolidayRow(holiday: holiday)
                }
            }
        }
    }
}

struct HolidayCalendarView: View {
    @ObservedObject var holidayManager: HolidayManager
    private let months = ["1月", "2月", "3月", "4月", "5月", "6月", "7月", "8月", "9月", "10月", "11月", "12月"]
    
    var body: some View {
        LazyVGrid(columns: Array(repeating: GridItem(.flexible()), count: 4), spacing: 10) {
            ForEach(0..<12) { month in
                MonthCell(
                    month: months[month],
                    holidays: holidayManager.holidaysForMonth(month + 1)
                )
            }
        }
    }
}

struct MonthCell: View {
    let month: String
    let holidays: [Holiday]
    
    var body: some View {
        VStack(spacing: 4) {
            Text(month)
                .font(.caption)
                .fontWeight(.medium)
            
            if !holidays.isEmpty {
                ForEach(holidays) { holiday in
                    Text(holiday.name)
                        .font(.system(size: 8))
                        .padding(2)
                        .background(Color.red.opacity(0.8))
                        .foregroundColor(.white)
                        .cornerRadius(2)
                }
            } else {
                Text("无")
                    .font(.system(size: 8))
                    .foregroundColor(.secondary)
            }
        }
        .frame(height: 60)
        .padding(4)
        .background(Color.gray.opacity(0.1))
        .cornerRadius(6)
    }
}

struct HolidayRow: View {
    let holiday: Holiday
    
    var body: some View {
        HStack {
            VStack(alignment: .leading) {
                Text(holiday.name)
                    .font(.headline)
                Text(formattedDate(holiday.date))
                    .font(.caption)
                    .foregroundColor(.secondary)
            }
            
            Spacer()
            
            Text("\(holiday.duration)天")
                .font(.caption)
                .padding(.horizontal, 8)
                .padding(.vertical, 4)
                .background(Color.green.opacity(0.2))
                .foregroundColor(.green)
                .cornerRadius(4)
        }
        .padding(.horizontal)
    }
    
    func formattedDate(_ date: Date) -> String {
        let formatter = DateFormatter()
        formatter.dateFormat = "yyyy年MM月dd日"
        return formatter.string(from: date)
    }
}

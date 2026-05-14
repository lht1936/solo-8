import Foundation
import Combine

struct Holiday: Identifiable {
    let id = UUID()
    let name: String
    let date: Date
    let month: Int
    let duration: Int
}

class HolidayManager: ObservableObject {
    @Published var holidays: [Holiday] = []
    @Published var upcomingHolidays: [Holiday] = []
    
    func loadHolidays() {
        let calendar = Calendar.current
        let year = calendar.component(.year, from: Date())
        
        let holidayData = [
            ("元旦", 1, 1, 3),
            ("春节", 2, 10, 7),
            ("清明节", 4, 4, 3),
            ("劳动节", 5, 1, 5),
            ("端午节", 6, 10, 3),
            ("中秋节", 9, 17, 3),
            ("国庆节", 10, 1, 7)
        ]
        
        var tempHolidays: [Holiday] = []
        
        for (name, month, day, duration) in holidayData {
            var components = DateComponents()
            components.year = year
            components.month = month
            components.day = day
            
            if let date = calendar.date(from: components) {
                tempHolidays.append(Holiday(
                    name: name,
                    date: date,
                    month: month,
                    duration: duration
                ))
            }
        }
        
        DispatchQueue.main.async {
            self.holidays = tempHolidays
            self.updateUpcomingHolidays()
        }
    }
    
    func updateUpcomingHolidays() {
        let now = Date()
        upcomingHolidays = holidays
            .filter { $0.date >= now }
            .sorted { $0.date < $1.date }
    }
    
    func holidaysForMonth(_ month: Int) -> [Holiday] {
        return holidays.filter { $0.month == month }
    }
}

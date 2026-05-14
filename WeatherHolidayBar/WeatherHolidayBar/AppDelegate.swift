import Cocoa
import SwiftUI

@main
class AppDelegate: NSObject, NSApplicationDelegate {
    var statusItem: NSStatusItem!
    var popover: NSPopover!
    var weatherManager = WeatherManager()
    var holidayManager = HolidayManager()
    
    func applicationDidFinishLaunching(_ aNotification: Notification) {
        NSApp.setActivationPolicy(.accessory)
        
        setupStatusItem()
        setupPopover()
        weatherManager.fetchWeather()
        holidayManager.loadHolidays()
        
        Timer.scheduledTimer(withTimeInterval: 3600, repeats: true) { _ in
            self.weatherManager.fetchWeather()
        }
    }
    
    func setupStatusItem() {
        statusItem = NSStatusBar.system.statusItem(withLength: NSStatusItem.variableLength)
        
        if let button = statusItem.button {
            updateStatusItemTitle()
            button.action = #selector(togglePopover(_:))
        }
        
        NotificationCenter.default.addObserver(
            self,
            selector: #selector(updateStatusItemTitle),
            name: NSNotification.Name("WeatherUpdated"),
            object: nil
        )
    }
    
    @objc func updateStatusItemTitle() {
        let dateFormatter = DateFormatter()
        dateFormatter.dateFormat = "MM/dd"
        let dateString = dateFormatter.string(from: Date())
        
        let weatherText = weatherManager.currentWeather ?? "--"
        let title = "\(dateString) \(weatherText)"
        
        DispatchQueue.main.async {
            self.statusItem.button?.title = title
        }
    }
    
    func setupPopover() {
        popover = NSPopover()
        popover.contentSize = NSSize(width: 400, height: 500)
        popover.behavior = .transient
        popover.contentViewController = NSHostingController(
            rootView: ContentView(
                weatherManager: weatherManager,
                holidayManager: holidayManager
            )
        )
    }
    
    @objc func togglePopover(_ sender: AnyObject?) {
        if let button = statusItem.button {
            if popover.isShown {
                popover.performClose(sender)
            } else {
                popover.show(relativeTo: button.bounds, of: button, preferredEdge: .minY)
            }
        }
    }
    
    func applicationWillTerminate(_ aNotification: Notification) {
    }
}

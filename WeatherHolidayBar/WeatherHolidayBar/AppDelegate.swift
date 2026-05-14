import Cocoa
import SwiftUI

class AppDelegate: NSObject, NSApplicationDelegate {
    private var statusItem: NSStatusItem?
    private var popover: NSPopover?
    private let weatherManager = WeatherManager()
    private let holidayManager = HolidayManager()
    
    func applicationDidFinishLaunching(_ aNotification: Notification) {
        DispatchQueue.main.asyncAfter(deadline: .now() + 0.1) {
            NSApp.setActivationPolicy(.accessory)
            self.setupStatusItem()
            self.setupPopover()
            self.weatherManager.fetchWeather()
            self.holidayManager.loadHolidays()
        }
        
        Timer.scheduledTimer(withTimeInterval: 3600, repeats: true) { _ in
            self.weatherManager.fetchWeather()
        }
    }
    
    private func setupStatusItem() {
        statusItem = NSStatusBar.system.statusItem(withLength: NSStatusItem.variableLength)
        
        guard let statusItem = statusItem, let button = statusItem.button else {
            print("Error: Could not create status item button")
            return
        }
        
        button.target = self
        button.action = #selector(togglePopover(_:))
        button.sendAction(on: .leftMouseUp)
        
        let dateFormatter = DateFormatter()
        dateFormatter.dateFormat = "MM/dd"
        let dateString = dateFormatter.string(from: Date())
        
        DispatchQueue.main.async {
            button.title = "\(dateString) 🌤"
            button.font = NSFont.menuBarFont(ofSize: 13)
        }
        
        NotificationCenter.default.addObserver(
            self,
            selector: #selector(updateStatusItemTitle),
            name: NSNotification.Name("WeatherUpdated"),
            object: nil
        )
    }
    
    @objc private func updateStatusItemTitle() {
        DispatchQueue.main.async {
            guard let button = self.statusItem?.button else { return }
            
            let dateFormatter = DateFormatter()
            dateFormatter.dateFormat = "MM/dd"
            let dateString = dateFormatter.string(from: Date())
            
            let weatherText = self.weatherManager.currentWeather ?? "🌤"
            button.title = "\(dateString) \(weatherText)"
        }
    }
    
    private func setupPopover() {
        popover = NSPopover()
        popover?.contentSize = NSSize(width: 400, height: 500)
        popover?.behavior = .transient
        popover?.contentViewController = NSHostingController(
            rootView: ContentView(
                weatherManager: weatherManager,
                holidayManager: holidayManager
            )
        )
    }
    
    @objc private func togglePopover(_ sender: NSStatusBarButton?) {
        guard let button = sender, let popover = popover else { return }
        
        if popover.isShown {
            popover.performClose(sender)
        } else {
            popover.show(relativeTo: button.bounds, of: button, preferredEdge: .minY)
            NSApp.activate(ignoringOtherApps: true)
        }
    }
    
    func applicationWillTerminate(_ aNotification: Notification) {
        if let statusItem = statusItem {
            NSStatusBar.system.removeStatusItem(statusItem)
        }
    }
}

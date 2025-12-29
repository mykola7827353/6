import Foundation
import SwiftUI
import Combine

class WeatherCacheManager {
    private let fileName = "last_weather.json"
    
    private var fileURL: URL? {
        FileManager.default.urls(for: .documentDirectory, in: .userDomainMask).first?.appendingPathComponent(fileName)
    }
    
    func saveToDisk(weather: WeatherResponse) {
        guard let url = fileURL else { return }
        do {
            let data = try JSONEncoder().encode(weather)
            try data.write(to: url)
            print("Погоду збережено локально через FileManager")
        } catch {
            print("Помилка запису файлу: \(error)")
        }
    }
    
    func loadFromDisk() -> WeatherResponse? {
        guard let url = fileURL, FileManager.default.fileExists(atPath: url.path) else { return nil }
        do {
            let data = try Data(contentsOf: url)
            return try JSONDecoder().decode(WeatherResponse.self, from: data)
        } catch {
            print("Помилка читання файлу: \(error)")
            return nil
        }
    }
}

class SettingsManager: ObservableObject {
    @Published var fontSize: Double {
        didSet { UserDefaults.standard.set(fontSize, forKey: "appFontSize") }
    }
    
    @Published var useMetricUnits: Bool {
        didSet { UserDefaults.standard.set(useMetricUnits, forKey: "useMetricUnits") }
    }
    
    init() {
        self.fontSize = UserDefaults.standard.double(forKey: "appFontSize") == 0 ? 18 : UserDefaults.standard.double(forKey: "appFontSize")
        self.useMetricUnits = UserDefaults.standard.object(forKey: "useMetricUnits") as? Bool ?? true
    }
}

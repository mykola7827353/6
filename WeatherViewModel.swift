import Foundation
import SwiftUI
import Combine

class WeatherViewModel: ObservableObject {
    @Published var cityName: String = ""
    @Published var temperature: String = "--"
    @Published var description: String = "Завантаження..."
    @Published var isLoading: Bool = false
    
    private let weatherService = WeatherService()
    private let cacheManager = WeatherCacheManager()
    
    init() {
        loadSavedWeather()
    }
    
    private func loadSavedWeather() {
        if let saved = cacheManager.loadFromDisk() {
            updateUI(with: saved)
            self.description = "Останні збережені дані"
        }
    }
    
    func getWeather() {
        guard !cityName.isEmpty else { return }
        isLoading = true
        
        weatherService.fetchWeather(for: cityName) { [weak self] result in
            self?.isLoading = false
            switch result {
            case .success(let weather):
                self?.cacheManager.saveToDisk(weather: weather)
                self?.updateUI(with: weather)
            case .failure:
                self?.description = "Місто не знайдено"
            }
        }
    }
    
    private func updateUI(with weather: WeatherResponse) {
        self.cityName = weather.name
        self.temperature = "\(Int(weather.main.temp))°C"
        self.description = weather.weather.first?.description.capitalized ?? ""
    }
}

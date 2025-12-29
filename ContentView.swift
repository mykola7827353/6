import Foundation
import SwiftUI
import Combine

struct ContentView: View {
    @StateObject var settings = SettingsManager()
    
    var body: some View {
        TabView {
            NavigationStack {
                WeatherContentView(settings: settings)
            }
            .tabItem {
                Label("Погода", systemImage: "cloud.sun.fill")
            }
            
            NavigationStack {
                SettingsView(settings: settings)
            }
            .tabItem {
                Label("Налаштування", systemImage: "gear")
            }
        }
    }
}

struct WeatherContentView: View {
    @StateObject private var viewModel = WeatherViewModel()
    @ObservedObject var settings: SettingsManager
    
    var body: some View {
        ZStack {
            LinearGradient(gradient: Gradient(colors: [.blue, .cyan]), startPoint: .top, endPoint: .bottom)
                .ignoresSafeArea()
            
            VStack(spacing: 20) {
                TextField("Пошук міста", text: $viewModel.cityName)
                    .padding()
                    .background(.white.opacity(0.8))
                    .cornerRadius(10)
                    .onSubmit { viewModel.getWeather() }
                
                VStack {
                    Text(viewModel.cityName)
                        .font(.system(size: settings.fontSize + 10, weight: .bold)) // Використання налаштувань
                    
                    Text(viewModel.temperature)
                        .font(.system(size: settings.fontSize + 40, weight: .thin))
                    
                    Text(viewModel.description)
                        .font(.system(size: settings.fontSize))
                }
                .foregroundColor(.white)
                .padding()
                
                Spacer()
            }
            .padding()
        }
    }
}

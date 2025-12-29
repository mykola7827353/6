import Foundation
import SwiftUI
import Combine

struct SettingsView: View {
    @ObservedObject var settings: SettingsManager
    
    var body: some View {
        Form {
            Section(header: Text("Інтерфейс")) {
                VStack(alignment: .leading) {
                    Text("Розмір шрифту: \(Int(settings.fontSize))")
                    Slider(value: $settings.fontSize, in: 14...30, step: 1)
                }
            }
            
            Section(header: Text("Одиниці вимірювання")) {
                Toggle("Використовувати Метричну систему (Celsius)", isOn: $settings.useMetricUnits)
            }
        }
        .navigationTitle("Налаштування")
    }
}

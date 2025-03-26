//
//  WeatherViewModel.swift
//  Reiseapp
//
//  Created by Dietmar Otto on 24.03.25.
//

import Foundation

@MainActor
class WeatherViewModel: ObservableObject {
    @Published var location: String = "Berlin"
    @Published var weather: WeatherResponse?
    @Published var errorMessage: String?

    private let repository = WeatherRepository()

    func loadWeather() {
        Task {
            do {
                weather = try await repository.fetchWeather(for: location)
                errorMessage = nil
            } catch {
                errorMessage = "Fehler beim Laden des Wetters."
                print(error.localizedDescription)
            }
        }
    }
}

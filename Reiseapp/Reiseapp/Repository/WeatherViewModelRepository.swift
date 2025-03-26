//
//  WeatherViewModelRepository.swift
//  Reiseapp
//
//  Created by Dietmar Otto on 24.03.25.
//

import Foundation

class WeatherRepository {
    func fetchWeather(for location: String) async throws -> WeatherResponse {
        let urlString = "https://weather-api167.p.rapidapi.com/api/weather/current?place=\(location.addingPercentEncoding(withAllowedCharacters: .urlQueryAllowed) ?? "")&units=metric&lang=de&mode=json"

        guard let url = URL(string: urlString) else {
            throw URLError(.badURL)
        }

        var request = URLRequest(url: url)
        request.cachePolicy = .reloadIgnoringLocalCacheData
        request.setValue("849b4b0092msh8386226aead4415p1d878ejsne252a551c0be", forHTTPHeaderField: "x-rapidapi-key")
        request.setValue("weather-api167.p.rapidapi.com", forHTTPHeaderField: "x-rapidapi-host")

        let (data, response) = try await URLSession.shared.data(for: request)
        guard let httpResponse = response as? HTTPURLResponse else {
            throw URLError(.badServerResponse)
        }

        if httpResponse.statusCode == 304 {
            throw URLError(.notConnectedToInternet)
        }

        return try JSONDecoder().decode(WeatherResponse.self, from: data)
    }
}

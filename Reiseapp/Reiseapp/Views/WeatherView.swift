//
//  WeatherView.swift
//  Reiseapp
//
//  Created by Dietmar Otto on 24.03.25.
//

import SwiftUI

struct WeatherView: View {
    @State private var location: String = "Berlin"
    @State private var weather: WeatherResponse?
    @State private var errorMessage: String?

    var body: some View {
        NavigationStack {
            VStack {
                HStack {
                    TextField("Ort eingeben", text: $location)
                        .textFieldStyle(RoundedBorderTextFieldStyle())
                        .padding(.leading)

                    Button(action: {
                        loadWeather()
                    }) {
                        Image(systemName: "arrow.right.circle.fill")
                            .font(.system(size: 28))
                            .foregroundColor(.accentColor)
                            .padding(.trailing)
                    }
                }
                .padding(.top, 20)

                Spacer()

                if let weather = weather {
                    VStack(spacing: 20) {
                        if let iconURL = URL(string: weather.weather.first?.icon ?? "") {
                            AsyncImage(url: iconURL) { phase in
                                switch phase {
                                case .empty:
                                    ProgressView()
                                case .success(let image):
                                    image
                                        .resizable()
                                        .aspectRatio(contentMode: .fit)
                                        .frame(width: 150, height: 150)
                                case .failure:
                                    Image(systemName: "questionmark.circle")
                                @unknown default:
                                    EmptyView()
                                }
                            }
                        }

                        Text("\(Int(weather.main.temprature))°C")
                            .font(.system(size: 48, weight: .bold))

                        Text(weather.weather.first?.description.capitalized ?? "")
                            .font(.title2)
                            .foregroundColor(.gray)
                    }
                    .multilineTextAlignment(.center)
                    .padding()
                } else if let errorMessage = errorMessage {
                    Text(errorMessage)
                        .foregroundColor(.red)
                        .padding()
                }

                Spacer()
            }
            .navigationTitle("Wetter")
            .onAppear {
                loadWeather()
            }
        }
    }

    private func fetchWeather(for location: String) async throws -> WeatherResponse {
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
            return self.weather!
        }

        return try JSONDecoder().decode(WeatherResponse.self, from: data)
    }

    private func loadWeather() {
        Task {
            do {
                weather = try await fetchWeather(for: location)
                errorMessage = nil
            } catch {
                errorMessage = "Fehler beim Laden des Wetters."
                print(error.localizedDescription)
            }
        }
    }
}

#Preview {
    WeatherView()
}

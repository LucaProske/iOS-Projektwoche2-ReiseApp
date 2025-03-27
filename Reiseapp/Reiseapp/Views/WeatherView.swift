//
//  WeatherView.swift
//  Reiseapp
//
//  Created by Dietmar Otto on 24.03.25.
//

import SwiftUI
import SwiftData

struct WeatherView: View {
    @StateObject private var viewModel = WeatherViewModel()
    @Query(sort: \Travel.createDate, order: .reverse) private var travels: [Travel]
    @Environment(\.modelContext) private var context

    var body: some View {
        VStack {
            HStack {
                TextField("Ort eingeben", text: $viewModel.location)
                    .textFieldStyle(RoundedBorderTextFieldStyle())
                    .padding(.leading)

                Button(action: {
                    viewModel.loadWeather()
                }) {
                    Image(systemName: "arrow.right.circle.fill")
                        .font(.system(size: 28))
                        .foregroundColor(.accentColor)
                        .padding(.trailing)
                }
            }
            .padding(.top, 20)

            Spacer()

            if let weather = viewModel.weather {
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
            } else if let errorMessage = viewModel.errorMessage {
                Text(errorMessage)
                    .foregroundColor(.red)
                    .padding()
            }

            Spacer()
        }
        .navigationTitle("Wetter")
        .onAppear {
            if let lastTravel = travels.first {
                viewModel.location = lastTravel.arrivalDestination
            }
            viewModel.loadWeather()
        }
    }
}


#Preview {
    WeatherView()
}

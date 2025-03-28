//
//  TravelDetailView.swift
//  Reiseapp
//
//  Created by Dietmar Otto on 24.03.25.
//

import SwiftUI

struct TravelDetailView: View {
    @StateObject private var viewModel = WeatherViewModel()
    let travel: Travel
    
    var body: some View {
        ZStack {
            BackgroundView()
            VStack {
                Text(travel.title)
                    .font(.title)
                    .underline()
                Image("Wolkenfall")
                    .resizable()
                    .scaledToFill().clipShape(Circle())
                    .frame(width: 200, height: 200)
                Text(travel.arrivalDestination)
                    .font(.title2)
                Form {
                    HStack {
                        Text("Anreise:")
                        Spacer()
                        Text("\(travel.travelStart, style: .date)")
                            .environment(\.locale, Locale(identifier: "de_DE"))
                    }
                    HStack {
                        Text("Abreise:")
                        Spacer()
                        Text("\(travel.travelEnd, style: .date)")
                            .environment(\.locale, Locale(identifier: "de_DE"))
                    }
                    Section("Reisende") {
                        ForEach(travel.traveler) { travelers in
                            Text("\(travelers.firstName) \(travelers.lastName)")
                            
                        }
                    }
                    .foregroundColor(.black)
                    Section("Wetter") {
                        if let weather = viewModel.weather {
                            HStack(spacing: 20) {
                                if let iconURL = URL(string: weather.weather.first?.icon ?? "") {
                                    AsyncImage(url: iconURL) { phase in
                                        switch phase {
                                            case .empty:
                                                ProgressView()
                                            case .success(let image):
                                                image
                                                    .resizable()
                                                    .aspectRatio(contentMode: .fit)
                                                    .frame(width: 100, height: 80)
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
                        } else {
                            Text("Wetter konnte nicht geladen werden")
                        }
                    }
                    .foregroundColor(.black)
                    Section("Gesamtbetrag") {
                        Text("\(String(format: "%.2f" ,travel.ticketPrice)) €")
                    }
                    .foregroundColor(.black)
                }
                .scrollContentBackground(.hidden)
            }
            .frame(maxHeight: 670)
        }
        .onAppear {
            viewModel.location = travel.arrivalDestination
            viewModel.loadWeather()
        }
    }
}

#Preview {
    TravelDetailView(travel: Travel(title: "Familienurlaub", travelStart: Date(), travelEnd: Date(), depaturedestination: "Hannover", arrivalDestination: "Berlin", ticketPrice: 250, traveler: [Traveler(firstName: "Peter", lastName: "Weiß", age: 23)], createDate: Date()))
}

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
            GeometryReader { geometry in
                Image("background")
                    .resizable()
                    .scaledToFill()
                    .aspectRatio(contentMode: .fill)
                    .frame(width: geometry.size.width)
                    .edgesIgnoringSafeArea(.all)
                    .opacity(0.7)
            }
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
                    Text("Abflug: \(travel.travelStart.formatted())")
                    Text("Rückflug: \(travel.travelEnd.formatted())")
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
                                                    .frame(width: 100, height: 150)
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

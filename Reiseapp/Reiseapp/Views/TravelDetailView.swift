//
//  TravelDetailView.swift
//  Reiseapp
//
//  Created by Dietmar Otto on 24.03.25.
//

import SwiftUI

struct TravelDetailView: View {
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
                        Text("Hier das wetter einfügen")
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
    }
}

#Preview {
    TravelDetailView(travel: Travel(title: "Familienurlaub", travelStart: Date(), travelEnd: Date(), depaturedestination: "Hannover", arrivalDestination: "Kroatien", ticketPrice: 250, traveler: [Traveler(firstName: "Peter", lastName: "Weiß", age: 23)], createDate: Date()))
}

//
//  TravelViewModel.swift
//  Reiseapp
//
//  Created by Dietmar Otto on 24.03.25.
//

import Foundation

class TravelViewModel: ObservableObject {
    @Published var travels: [Travel] = [
        .init(title: "Familienurlaub", travelStart: Date(), travelEnd: Date(), depaturedestination: "Hannover", arrivalDestination: "Kroatien", ticketPrice: 250, traveler: [Traveler(firstName: "Peter", lastName: "Weiß", age: 34)], createDate: Date()),
        .init(title: "Party", travelStart: Date(), travelEnd: Date(), depaturedestination: "Hannover", arrivalDestination: "Mallorca", ticketPrice: 250, traveler: [Traveler(firstName: "Peter", lastName: "Weiß", age: 27)], createDate: Date()),
        .init(title: "Mama Mia", travelStart: Date(), travelEnd: Date(), depaturedestination: "Hannover", arrivalDestination: "Italien", ticketPrice: 250, traveler: [Traveler(firstName: "Peter", lastName: "Weiß", age: 34)], createDate: Date())
    ]
}

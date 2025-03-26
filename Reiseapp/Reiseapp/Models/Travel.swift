//
//  Travel.swift
//  Reiseapp
//
//  Created by Dietmar Otto on 24.03.25.
//

 
import Foundation
struct Travel: Identifiable {
    var id = UUID()
    var title: String
    var travelStart: Date
    var travelEnd: Date
    var depaturedestination: String
    var arrivalDestination: String
    var ticketPrice: Double
    var traveler: [Traveler]
    var createDate: Date
}

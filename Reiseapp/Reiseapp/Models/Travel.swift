//
//  Travel.swift
//  Reiseapp
//
//  Created by Dietmar Otto on 24.03.25.
//

 
import Foundation
import SwiftData

@Model
final class Travel: Identifiable {
    var id = UUID()
    var title: String
    var travelStart: Date
    var travelEnd: Date
    var depaturedestination: String
    var arrivalDestination: String
    var ticketPrice: Double
    var traveler: [Traveler]
    var createDate: Date
    @Attribute(.externalStorage) var imageData: Data?

    init(title: String = "", travelStart: Date = Date(), travelEnd: Date = Date(), depaturedestination: String = "", arrivalDestination: String = "", ticketPrice: Double = 0.0, traveler: [Traveler] = [], createDate: Date = Date(), imageData: Data? = nil) {
        self.title = title
        self.travelStart = travelStart
        self.travelEnd = travelEnd
        self.depaturedestination = depaturedestination
        self.arrivalDestination = arrivalDestination
        self.ticketPrice = ticketPrice
        self.traveler = traveler
        self.createDate = createDate
        self.imageData = imageData
    }
}

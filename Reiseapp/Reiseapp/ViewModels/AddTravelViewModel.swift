//
//  AddTravelViewModel.swift
//  Reiseapp
//
//  Created by Heiko Köhler on 25.03.25.
//

import SwiftUI
import SwiftData

@Observable
class AddTravelViewModel {
    var title: String = ""
        var travelStart: Date = Date()
        var travelEnd: Date = Date()
        var departureDestination: String = ""
        var arrivalDestination: String = ""
        var ticketPriceString: String = ""
        var selectedImage: UIImage?
        var travelers: [Traveler] = []
    
    
}

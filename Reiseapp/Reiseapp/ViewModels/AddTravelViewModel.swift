//
//  AddTravelViewModel.swift
//  Reiseapp
//
//  Created by Heiko Köhler on 25.03.25.
//

import SwiftUI
import SwiftData

class AddTravelViewModel: ObservableObject {
    var title: String = ""
    var travelStart: Date = Date()
    var travelEnd: Date = Date()
    var departureDestination: String = ""
    var arrivalDestination: String = ""
    var ticketPriceString: String = ""
    var selectedImage: UIImage?
    @Published var localTravelers: [Traveler] = []

    var isSaveButtonDisabled: Bool {
        title.isEmpty || departureDestination.isEmpty || arrivalDestination.isEmpty || ticketPriceString.isEmpty
    }

    func saveTravel(modelContext: ModelContext) {
        if let ticketPrice = Double(ticketPriceString) {
            let newTravel = Travel(
                title: title,
                travelStart: travelStart,
                travelEnd: travelEnd,
                depaturedestination: departureDestination,
                arrivalDestination: arrivalDestination,
                ticketPrice: ticketPrice,
                traveler: localTravelers,
                createDate: Date()
            )
            modelContext.insert(newTravel)
        }
    }

    func addLocalTraveler(traveler: Traveler) {
        localTravelers.append(traveler)
    }

    func removeLocalTraveler(traveler: Traveler) {
        if let index = localTravelers.firstIndex(where: { $0.id == traveler.id }) {
            localTravelers.remove(at: index)
        }
    }

    var totalPrice: Double {
        if let price = Double(ticketPriceString) {
            return price * Double(localTravelers.count + 1)
        }
        return 0.0
    }
}


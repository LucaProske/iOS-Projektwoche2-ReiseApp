//
//  TravelViewModel.swift
//  Reiseapp
//
//  Created by Dietmar Otto on 24.03.25.
//

import Foundation
import SwiftData
@MainActor
class TravelViewModel: ObservableObject {
    @Published var travels: [Travel] = []
    
    func deleteTravel(_ travel: Travel) {
        if let index = travels.firstIndex(where: {$0.id == travel.id}) {
            travels.remove(at: index)
        }
    }
}

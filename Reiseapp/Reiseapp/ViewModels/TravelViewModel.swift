//
//  TravelViewModel.swift
//  Reiseapp
//
//  Created by Dietmar Otto on 24.03.25.
//

import SwiftUI
import SwiftData

class TravelViewModel: ObservableObject {
    
    func loadImage(from data: Data?) -> Image? {
            if let data = data, let uiImage = UIImage(data: data) {
                return Image(uiImage: uiImage)
            }
            return nil
        }
}

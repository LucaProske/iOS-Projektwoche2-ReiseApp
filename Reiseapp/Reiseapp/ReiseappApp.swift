//
//  ReiseappApp.swift
//  Reiseapp
//
//  Created by Florian Rhein on 24.03.25.
//

import SwiftUI

@main
struct ReiseappApp: App {
    @StateObject private var travel = TravelViewModel()
    var body: some Scene {
        WindowGroup {
            LogInView()
        }
        
        
        
    }
}

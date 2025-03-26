//
//  ReiseappApp.swift
//  Reiseapp
//
//  Created by Florian Rhein on 24.03.25.
//

import SwiftUI
import SwiftData
@main
struct ReiseappApp: App {
    @StateObject private var travel = TravelViewModel()
    var body: some Scene {
        WindowGroup {
            LogInView()
        }
        .modelContainer(for: [Travel.self])
        
        
    }
}

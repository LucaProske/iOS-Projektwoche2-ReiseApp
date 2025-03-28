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
    @StateObject private var loginViewModel = LoginViewModel()
    @AppStorage("darkModeEnabled") private var darkModeEnabled: Bool = false
    
    var body: some Scene {
        WindowGroup {
            Group {
                if UserDefaults.standard.bool(forKey: "isUserLoggedIn") || loginViewModel.loginSuccess {
                    NavigatorView()
                } else {
                    LogInView()
                }
            }
            .preferredColorScheme(darkModeEnabled ? .dark : .light)
        }
        .modelContainer(for: [Travel.self])
        .environmentObject(loginViewModel)
        .environmentObject(travel)
    }
}

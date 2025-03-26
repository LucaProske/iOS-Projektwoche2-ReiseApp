//
//  ContentView.swift
//  Reiseapp
//
//  Created by Florian Rhein on 24.03.25.
//

import SwiftUI

struct NavigatorView: View {
    @State var selection = "Reisen"

    init() {
        UITabBar.appearance().unselectedItemTintColor = UIColor.white
    }
    var body: some View {
        ZStack {
            TabView(selection: $selection){
                Tab("Reisen", systemImage: "sailboat", value: "Reisen") {
                    NavigationStack {
                        HomeView()
                            .background(BackgroundView())
                    }
                }
                Tab("Flüge", systemImage: "airplane", value: "Flüge") {
                    NavigationStack {
                        SearchFlightView()
                            .background(BackgroundView())
                    }
                }
                Tab("Wetter", systemImage: "cloud.sun", value: "Wetter") {
                    NavigationStack {
                        WeatherView()
                            .background(BackgroundView())
                    }
                }
                Tab("Einstellungen", systemImage: "gear", value: "Einstellungen") {
                    NavigationStack {
                        SettingsView()
                            .background(BackgroundView())
                    }
                }
            }
            .tint(.yellow)
            .navigationBarBackButtonHidden(true)
        }
    }
}
#Preview {
    NavigatorView()
        .environmentObject(TravelViewModel())
        .modelContainer(for: [Travel.self])
}

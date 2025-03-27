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
                        ZStack {
                            BackgroundView()
                            HomeView()
                        }
                    }
                }
                Tab("Flüge", systemImage: "airplane", value: "Flüge") {
                    NavigationStack {
                        ZStack {
                            BackgroundView()
                            SearchFlightView()
                        }
                    }
                }
                Tab("Wetter", systemImage: "cloud.sun", value: "Wetter") {
                    NavigationStack {
                        ZStack {
                            BackgroundView()
                            WeatherView()
                        }
                    }
                }
                Tab("Einstellungen", systemImage: "gear", value: "Einstellungen") {
                    NavigationStack {
                        ZStack {
                            BackgroundView()
                            SettingsView()
                        }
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

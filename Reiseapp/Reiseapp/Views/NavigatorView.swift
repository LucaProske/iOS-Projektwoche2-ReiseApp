//
//  ContentView.swift
//  Reiseapp
//
//  Created by Florian Rhein on 24.03.25.
//

import SwiftUI

//MARK: TabBar
//Tab 1 HomeView
//Tab 2 Flüge
//Tab 3 Wetter
//Tab 4 Einstellungen


struct NavigatorView: View {
    @State var selection = "Reisen"
 //   @ObservedObject var platzHalter: PlatzHalter = .shared
        
    var body: some View {
        TabView(selection: $selection) {
            Tab("Reisen", systemImage: "sailboat", value: "Reisen") {
                NavigationStack {
                    HomeView()
                }
            }
//            .badge(platzHalter.itemCount > 0 ? "\(platzHalter.itemCount)" : "")
            Tab("Flüge", systemImage: "airplane", value: "Flüge") {
                NavigationStack {
                    SearchFlightView()
                }
            }
            Tab("Wetter", systemImage: "cloud.sun", value: "Wetter") {
                NavigationStack {
                    WeatherView()
                }
            }
            Tab("Einstellungen", systemImage: "gear", value: "Einstellungen") {
                NavigationStack {
                    SettingsView()
                }
            }
        }
        .navigationBarBackButtonHidden(true)
    }
}
#Preview {
    NavigatorView()
}

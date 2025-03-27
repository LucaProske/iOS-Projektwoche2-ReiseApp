//
//  SettingsView.swift
//  Reiseapp
//
//  Created by Pascal Frerks on 24.03.25.
//

import SwiftUI

struct SettingsView: View {
    @EnvironmentObject private var loginViewModel: LoginViewModel
    @AppStorage("darkModeEnabled") private var darkModeEnabled: Bool = false
    @State private var sendUserData: Bool = true
    @State private var startLocation: String = ""
    
    var body: some View {
        NavigationView {
            Form {
                Section(header: Label("Persönliche Einstellungen", systemImage: "person"), footer: Text("Ihre Nutzerdaten werden Anonym verarbeitet, um die Qualität der App zu sichern.")) {
                    TextField("Abreiseort", text: $startLocation)
                    Toggle("Dunkelmodus", isOn: $darkModeEnabled)
                    Toggle("Nutzerdaten teilen", isOn: $sendUserData)
                }
                Section(header: Label("Hilfe", systemImage: "questionmark.circle")) {
                    Button("Support-Website öffnen", systemImage: "globe") {
                        if let url = URL(string: "https://support.reiseapp.de") {
                            UIApplication.shared.open(url)
                        }
                    }
                    
                    Button("Support anrufen", systemImage: "phone") {
                        if let url = URL(string: "tel://+491746060695") {
                            UIApplication.shared.open(url)
                        }
                    }
                    
                }
                Section(header: Label("Konto", systemImage: "person")) {
                    Button("Abmelden") {
                        UserDefaults.standard.set(false, forKey: "isUserLoggedIn")
                        loginViewModel.loginSuccess = false
                    }
                }
            }
            .navigationTitle("Einstellungen")
            .scrollContentBackground(.hidden)
                        .background(Color.gray.opacity(0.4))
        }
    }
}

#Preview {
    SettingsView()
}

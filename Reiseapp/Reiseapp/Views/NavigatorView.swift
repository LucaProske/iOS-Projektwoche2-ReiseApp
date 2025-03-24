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
    var body: some View {
        VStack {
            Image(systemName: "globe")
                .imageScale(.large)
                .foregroundStyle(.tint)
            Text("Hello, world!")
        }
        .padding()
    }
}

#Preview {
    NavigatorView()
}

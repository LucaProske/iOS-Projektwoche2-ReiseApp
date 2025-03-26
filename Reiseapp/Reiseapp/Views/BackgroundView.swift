//
//  BackgroundView.swift
//  Reiseapp
//
//  Created by Dietmar Otto on 26.03.25.
//

import SwiftUI

struct BackgroundView: View {
    var body: some View {
        
            Image("background")
            .resizable()
            .scaledToFill()
            .aspectRatio(contentMode: .fill)
            .edgesIgnoringSafeArea(.all)
            .opacity(0.7)
    }
}

#Preview {
    BackgroundView()
}

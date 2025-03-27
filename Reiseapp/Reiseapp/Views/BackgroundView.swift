//
//  BackgroundView.swift
//  Reiseapp
//
//  Created by Dietmar Otto on 26.03.25.
//

import SwiftUI

struct BackgroundView: View {
    var body: some View {
        
        GeometryReader { geometry in
            Image("background")
                .resizable()
                .scaledToFill()
                .aspectRatio(contentMode: .fill)
                .frame(width: geometry.size.width)
                .edgesIgnoringSafeArea(.all)
                .opacity(0.7)
        }
    }
}

#Preview {
    BackgroundView()
}

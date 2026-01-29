//
//  SplashView.swift
//  LyricsLibrary
//
//  Created on 29/01/2026.
//

import SwiftUI

struct SplashView: View {
    @State private var isActive = false
    
    var body: some View {
        if isActive {
            ContentView()
        } else {
            ZStack {
                // Background color #1c3965
                Color(red: 0x1c / 255.0, green: 0x39 / 255.0, blue: 0x65 / 255.0)
                    .ignoresSafeArea()
                
                VStack(spacing: 20) {
                    // Logo image
                    Image("MotleyCrewLogo")
                        .resizable()
                        .scaledToFit()
                        .frame(maxWidth: 600)
                        .padding(.horizontal, 40)
                    
                    // "Lyric Library" text below logo
                    Text("Lyric Library")
                        .font(.title2)
                        .foregroundColor(.white)
                        .fontWeight(.medium)
                }
            }
            .onAppear {
                // Show splash for 2 seconds then transition to main app
                DispatchQueue.main.asyncAfter(deadline: .now() + 2.0) {
                    withAnimation {
                        isActive = true
                    }
                }
            }
        }
    }
}

#Preview {
    SplashView()
}

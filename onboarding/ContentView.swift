//
//  ContentView.swift
//  onboarding
//
//  Created by Murzabay Gaukhar on 20.02.2026.
//

import SwiftUI

struct ContentView: View {
    @AppStorage("isOnboardingComplete") private var isOnboardingComplete = false
    
    var body: some View {
        Group {
            if isOnboardingComplete {
                MainView()
            } else {
                OnboardingView(isOnboardingComplete: $isOnboardingComplete)
            }
        }
    }
}

struct MainView: View {
    var body: some View {
        VStack(spacing: 20) {
            Image(systemName: "checkmark.circle.fill")
                .imageScale(.large)
                .foregroundColor(.green)
                .font(.system(size: 60))
            
            Text("Welcome!")
                .font(.system(size: 32, weight: .bold))
            
            Text("Onboarding completed successfully")
                .font(.system(size: 18))
                .foregroundColor(.secondary)
                .multilineTextAlignment(.center)
        }
        .padding()
    }
}

#Preview {
    ContentView()
}

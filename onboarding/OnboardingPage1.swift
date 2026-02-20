//
//  OnboardingPage1.swift
//  onboarding
//
//  Created by Murzabay Gaukhar on 20.02.2026.
//

import SwiftUI

struct OnboardingPage1: View {
    var body: some View {
        VStack(spacing: 30) {
            Spacer()
            
            // Icon/Image
            ZStack {
                Circle()
                    .fill(Color.blue.opacity(0.2))
                    .frame(width: 150, height: 150)
                
                Image(systemName: "suitcase.fill")
                    .font(.system(size: 70))
                    .foregroundColor(.blue)
            }
            .padding(.bottom, 20)
            
            // Title
            Text("Путешествия без лишних шагов")
                .font(.system(size: 36, weight: .bold))
                .foregroundColor(.white)
                .multilineTextAlignment(.center)
            
            // Description
            VStack(spacing: 16) {
                Text("Находите лучшие туры, сравнивайте цены и выбирайте идеальный вариант — всё в одном месте.")
                    .font(.system(size: 18))
                    .foregroundColor(.white.opacity(0.9))
                    .multilineTextAlignment(.center)
                    .lineSpacing(6)
            }
            .padding(.horizontal, 40)
            
            Spacer()
            Spacer()
        }
    }
}

#Preview {
    ZStack {
        LinearGradient(
            gradient: Gradient(colors: [
                Color(red: 0.1, green: 0.1, blue: 0.2),
                Color(red: 0.2, green: 0.1, blue: 0.3)
            ]),
            startPoint: .topLeading,
            endPoint: .bottomTrailing
        )
        .ignoresSafeArea()
        
        OnboardingPage1()
    }
}

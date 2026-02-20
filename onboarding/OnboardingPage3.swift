//
//  OnboardingPage3.swift
//  onboarding
//
//  Created by Murzabay Gaukhar on 20.02.2026.
//

import SwiftUI

struct OnboardingPage3: View {
    @Binding var isOnboardingComplete: Bool
    
    var body: some View {
        VStack(spacing: 30) {
            Spacer()
            
            // Icon/Image
            ZStack {
                Circle()
                    .fill(Color.green.opacity(0.2))
                    .frame(width: 150, height: 150)
                
                Image(systemName: "shield.checkered")
                    .font(.system(size: 70))
                    .foregroundColor(.green)
            }
            .padding(.bottom, 20)
            
            // Title
            Text("Бронируйте с уверенностью")
                .font(.system(size: 36, weight: .bold))
                .foregroundColor(.white)
                .multilineTextAlignment(.center)
            
            // Description
            VStack(spacing: 16) {
                Text("Прозрачные условия, проверенные предложения и поддержка на каждом этапе вашего путешествия.")
                    .font(.system(size: 18))
                    .foregroundColor(.white.opacity(0.9))
                    .multilineTextAlignment(.center)
                    .lineSpacing(6)
            }
            .padding(.horizontal, 40)
            
            // Get Started button
            Button(action: {
                withAnimation {
                    isOnboardingComplete = true
                }
            }) {
                Text("Начать")
                    .font(.system(size: 18, weight: .semibold))
                    .foregroundColor(.white)
                    .frame(maxWidth: .infinity)
                    .padding(.vertical, 16)
                    .background(Color.green)
                    .cornerRadius(25)
            }
            .padding(.horizontal, 40)
            .padding(.top, 20)
            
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
        
        OnboardingPage3(isOnboardingComplete: .constant(false))
    }
}

//
//  OnboardingPage2.swift
//  onboarding
//
//  Created by Murzabay Gaukhar on 20.02.2026.
//

import SwiftUI

struct OnboardingPage2: View {
    var body: some View {
        VStack(spacing: 40) {
            Spacer()
            
            // Icon/Image
            ZStack {
                Circle()
                    .fill(Color.purple.opacity(0.2))
                    .frame(width: 150, height: 150)
                
                Image(systemName: "magnifyingglass")
                    .font(.system(size: 70))
                    .foregroundColor(.purple)
            }
            .padding(.bottom, 20)
            
            // Title
            Text("Умный поиск — точный результат")
                .font(.system(size: 36, weight: .bold))
                .foregroundColor(.white)
                .multilineTextAlignment(.center)
            
            // Description
            VStack(spacing: 16) {
                Text("Фильтруйте по бюджету, датам и направлениям. Мы подберём то, что подходит именно вам.")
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

struct FeatureRow: View {
    let icon: String
    let title: String
    let description: String
    
    var body: some View {
        HStack(spacing: 16) {
            ZStack {
                Circle()
                    .fill(Color.white.opacity(0.1))
                    .frame(width: 50, height: 50)
                
                Image(systemName: icon)
                    .font(.system(size: 24))
                    .foregroundColor(.white)
            }
            
            VStack(alignment: .leading, spacing: 4) {
                Text(title)
                    .font(.system(size: 18, weight: .semibold))
                    .foregroundColor(.white)
                
                Text(description)
                    .font(.system(size: 14))
                    .foregroundColor(.white.opacity(0.7))
            }
            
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
        
        OnboardingPage2()
    }
}

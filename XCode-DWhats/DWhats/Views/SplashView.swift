//
//  SplashView.swift
//  DWhats
//
//  Splash estilo Android: fondo verde, logo D! Whats, texto blanco.
//

import SwiftUI

struct SplashView: View {
    @State private var isActive = false

    var body: some View {
        Group {
            if isActive {
                ContentView()
            } else {
                ZStack {
                    Color("BrandGreen")
                        .ignoresSafeArea()
                    VStack(spacing: 20) {
                        logoView
                        Text("splash_tagline")
                            .font(.title3)
                            .fontWeight(.medium)
                            .foregroundColor(.white)
                        Text("app_version")
                            .font(.subheadline)
                            .foregroundColor(.white.opacity(0.9))
                            .padding(.top, 4)
                    }
                }
            }
        }
        .onAppear {
            SubscriptionService.refreshPremiumStatus()
            DispatchQueue.main.asyncAfter(deadline: .now() + 1.5) {
                withAnimation { isActive = true }
            }
        }
    }

    private var logoView: some View {
        VStack(spacing: 2) {
            Text("D!")
                .font(.system(size: 44, weight: .bold))
                .foregroundColor(.white)
            Text("Whats")
                .font(.system(size: 28, weight: .semibold))
                .foregroundColor(.white)
        }
        .padding(.horizontal, 32)
        .padding(.vertical, 24)
        .background(
            RoundedRectangle(cornerRadius: 20)
                .fill(Color.white.opacity(0.15))
        )
    }
}

struct SplashView_Previews: PreviewProvider {
    static var previews: some View {
        SplashView()
    }
}

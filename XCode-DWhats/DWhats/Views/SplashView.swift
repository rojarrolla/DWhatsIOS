//
//  SplashView.swift
//  DWhats
//
//  Splash: fondo amarillo ML (#FFE600 / BrandGreen), logo D! Whats en negro.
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
                            .foregroundColor(.black)
                        Text("app_version")
                            .font(.subheadline)
                            .foregroundColor(.black.opacity(0.75))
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
                .foregroundColor(.black)
            Text("Whats")
                .font(.system(size: 28, weight: .semibold))
                .foregroundColor(.black)
        }
        .padding(.horizontal, 32)
        .padding(.vertical, 24)
        .background(
            RoundedRectangle(cornerRadius: 20)
                .fill(Color.black.opacity(0.08))
        )
    }
}

struct SplashView_Previews: PreviewProvider {
    static var previews: some View {
        SplashView()
    }
}

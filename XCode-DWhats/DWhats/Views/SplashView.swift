//
//  SplashView.swift
//  DWhats
//

import SwiftUI

struct SplashView: View {
    @State private var isActive = false

    var body: some View {
        Group {
            if isActive {
                ContentView()
            } else {
                VStack(spacing: 16) {
                    Text("DWhats!")
                        .font(.largeTitle)
                        .fontWeight(.bold)
                    Text("Chat directo de WhatsApp")
                        .font(.subheadline)
                        .foregroundColor(.secondary)
                    Text("v1.0.0")
                        .font(.caption)
                        .foregroundColor(.secondary)
                        .padding(.top, 8)
                }
                .frame(maxWidth: .infinity, maxHeight: .infinity)
                .background(Color(.systemBackground))
            }
        }
        .onAppear {
            DispatchQueue.main.asyncAfter(deadline: .now() + 1.5) {
                withAnimation { isActive = true }
            }
        }
    }
}

struct SplashView_Previews: PreviewProvider {
    static var previews: some View {
        SplashView()
    }
}

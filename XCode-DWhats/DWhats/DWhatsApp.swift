//
//  DWhatsApp.swift
//  DWhats
//
//  DWhats! para iOS - Chat directo de WhatsApp
//  Xcode 14.2, macOS Monterey, iOS 15+
//

import SwiftUI
import UIKit

@main
struct DWhatsApp: App {
    let persistenceController = PersistenceController.shared
    @AppStorage("selected_language") private var language = "en"
    @AppStorage("theme") private var theme = "system"

    init() {
        // BrandGreen = amarillo Mercado Libre #FFE600
        let brand = UIColor(named: "BrandGreen") ?? UIColor(red: 1.0, green: 0.902, blue: 0.0, alpha: 1)
        let titleFont = UIFont.systemFont(ofSize: 22, weight: .bold)

        let appearance = UINavigationBarAppearance()
        appearance.configureWithOpaqueBackground()
        appearance.backgroundColor = brand
        appearance.titleTextAttributes = [
            .foregroundColor: UIColor.black,
            .font: titleFont
        ]
        appearance.largeTitleTextAttributes = [
            .foregroundColor: UIColor.black,
            .font: UIFont.systemFont(ofSize: 28, weight: .bold)
        ]

        let nav = UINavigationBar.appearance()
        nav.standardAppearance = appearance
        nav.scrollEdgeAppearance = appearance
        nav.compactAppearance = appearance
        nav.tintColor = .black
    }

    var body: some Scene {
        WindowGroup {
            SplashView()
                .environment(\.managedObjectContext, persistenceController.container.viewContext)
                .environment(\.locale, Locale(identifier: language))
                .preferredColorScheme(preferredScheme)
        }
    }

    private var preferredScheme: ColorScheme? {
        switch theme {
        case "light": return .light
        case "dark": return .dark
        default: return nil
        }
    }
}

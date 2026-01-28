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

    init() {
        let green = UIColor(named: "BrandGreen") ?? UIColor(red: 0.145, green: 0.827, blue: 0.4, alpha: 1)
        let nav = UINavigationBar.appearance()
        nav.barTintColor = green
        nav.isTranslucent = false
        nav.titleTextAttributes = [.foregroundColor: UIColor.white]
        nav.largeTitleTextAttributes = [.foregroundColor: UIColor.white]
        nav.tintColor = .white
    }

    var body: some Scene {
        WindowGroup {
            SplashView()
                .environment(\.managedObjectContext, persistenceController.container.viewContext)
                .environment(\.locale, Locale(identifier: language))
        }
    }
}

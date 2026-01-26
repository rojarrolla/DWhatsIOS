//
//  DWhatsApp.swift
//  DWhats
//
//  DWhats! para iOS - Chat directo de WhatsApp
//  Xcode 14.2, macOS Monterey, iOS 15+
//

import SwiftUI

@main
struct DWhatsApp: App {
    let persistenceController = PersistenceController.shared

    var body: some Scene {
        WindowGroup {
            SplashView()
                .environment(\.managedObjectContext, persistenceController.container.viewContext)
        }
    }
}

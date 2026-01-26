//
//  SettingsView.swift
//  DWhats
//

import SwiftUI

struct SettingsView: View {
    @AppStorage("selected_language") private var language = "en"
    @AppStorage("default_country") private var defaultCountry = "US"
    @AppStorage("theme") private var theme = "system"

    var body: some View {
        Form {
            Section(header: Text("general_settings")) {
                Picker("theme_settings", selection: $theme) {
                    Text("theme_light").tag("light")
                    Text("theme_dark").tag("dark")
                    Text("theme_system").tag("system")
                }
                Picker("language_settings", selection: $language) {
                    Text("language_english").tag("en")
                    Text("language_spanish").tag("es")
                }
            }
            Section(header: Text("about_section")) {
                NavigationLink(destination: AboutView()) {
                    Text("about")
                }
            }
            Section(header: Text("privacy_settings")) {
                Button("clear_all_data", role: .destructive) { }
            }
        }
        .navigationTitle("settings")
    }
}

struct SettingsView_Previews: PreviewProvider {
    static var previews: some View {
        NavigationView {
            SettingsView()
        }
    }
}

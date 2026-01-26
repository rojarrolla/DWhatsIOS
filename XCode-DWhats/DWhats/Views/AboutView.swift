//
//  AboutView.swift
//  DWhats
//

import SwiftUI

struct AboutView: View {
    var body: some View {
        Form {
            Section {
                Text("about_description")
            }
            Section {
                Text("about_developer")
                    .font(.caption)
            }
        }
        .navigationTitle("about_title")
    }
}

struct AboutView_Previews: PreviewProvider {
    static var previews: some View {
        NavigationView {
            AboutView()
        }
    }
}

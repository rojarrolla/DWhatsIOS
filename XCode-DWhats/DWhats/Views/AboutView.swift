//
//  AboutView.swift
//  DWhats
//

import SwiftUI

struct AboutView: View {
    private static let contactEmail = "contacto@cobanetworks.com"
    private var mailtoURL: URL? { URL(string: "mailto:\(Self.contactEmail)") }

    var body: some View {
        Form {
            Section {
                Text("about_description")
            }
            Section(header: Text("about_contact")) {
                if let url = mailtoURL {
                    Link(destination: url) {
                        HStack {
                            Text("about_contact_email")
                            Spacer()
                            Text(Self.contactEmail)
                                .font(.caption)
                                .foregroundColor(.secondary)
                        }
                    }
                }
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

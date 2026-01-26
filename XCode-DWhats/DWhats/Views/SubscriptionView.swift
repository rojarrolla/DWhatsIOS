//
//  SubscriptionView.swift
//  DWhats
//
//  StoreKit 2: suscripciones mensual y anual (Fase 5)
//

import SwiftUI

struct SubscriptionView: View {
    var body: some View {
        Form {
            Section(header: Text("premium_benefits")) {
                Text("premium_description")
            }
            Section(header: Text("choose_subscription_plan")) {
                Button("subscribe_monthly") { }
                Button("subscribe_yearly") { }
            }
            Section {
                Button("restore_purchases") { }
            }
        }
        .navigationTitle("subscription_title")
    }
}

struct SubscriptionView_Previews: PreviewProvider {
    static var previews: some View {
        NavigationView {
            SubscriptionView()
        }
    }
}

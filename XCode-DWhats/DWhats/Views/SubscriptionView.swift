//
//  SubscriptionView.swift
//  DWhats
//
//  StoreKit 2: suscripciones mensual y anual (Fase 5).
//

import SwiftUI
import StoreKit

struct SubscriptionView: View {
    @State private var products: [Product] = []
    @State private var isLoading = true
    @State private var errorMessage: String?
    @State private var isPurchasing = false
    @State private var purchaseSuccess = false
    @State private var restoreSuccess: Bool?

    var body: some View {
        Form {
            Section(header: Text("premium_benefits")) {
                Text("premium_description")
            }
            Section(header: Text("choose_subscription_plan")) {
                if isLoading {
                    HStack {
                        ProgressView()
                        Text("loading").foregroundColor(.secondary)
                    }
                } else {
                    if let monthly = SubscriptionService.productMonthly() {
                        Button(action: { Task { await purchase(monthly) } }) {
                            HStack {
                                Text("subscribe_monthly")
                                Spacer()
                                Text(monthly.displayPrice)
                                    .foregroundColor(.secondary)
                            }
                        }
                        .disabled(isPurchasing)
                    }
                    if let yearly = SubscriptionService.productYearly() {
                        Button(action: { Task { await purchase(yearly) } }) {
                            HStack {
                                Text("subscribe_yearly")
                                Spacer()
                                Text(yearly.displayPrice)
                                    .foregroundColor(.secondary)
                            }
                        }
                        .disabled(isPurchasing)
                    }
                    if products.isEmpty && !isLoading {
                        Text("subscription_products_unavailable")
                            .foregroundColor(.secondary)
                    }
                }
            }
            Section {
                Button(action: { Task { await restore() } }) {
                    HStack {
                        Text("restore_purchases")
                        if isPurchasing { Spacer(); ProgressView() }
                    }
                }
                .disabled(isPurchasing)
            }
            if let msg = errorMessage {
                Section {
                    Text(msg).foregroundColor(.red)
                }
            }
            if purchaseSuccess || restoreSuccess == true {
                Section {
                    Text("subscription_active")
                        .foregroundColor(.green)
                }
            }
        }
        .navigationTitle("subscription_title")
        .onAppear {
            Task { await loadProducts() }
        }
    }

    private func loadProducts() async {
        isLoading = true
        errorMessage = nil
        _ = await SubscriptionService.loadProducts()
        await MainActor.run {
            products = [SubscriptionService.productMonthly(), SubscriptionService.productYearly()]
                .compactMap { $0 }
            isLoading = false
        }
    }

    private func purchase(_ product: Product) async {
        await MainActor.run { isPurchasing = true; errorMessage = nil }
        let ok = await SubscriptionService.purchase(product)
        await MainActor.run {
            isPurchasing = false
            purchaseSuccess = ok
            if !ok && !SubscriptionService.getCachedIsPremium() {
                errorMessage = "subscription_purchase_failed"
            }
        }
    }

    private func restore() async {
        await MainActor.run { isPurchasing = true; errorMessage = nil; restoreSuccess = nil }
        let ok = await SubscriptionService.restorePurchases()
        await MainActor.run {
            isPurchasing = false
            restoreSuccess = ok
            if !ok {
                errorMessage = "subscription_restore_failed"
            }
        }
    }
}

struct SubscriptionView_Previews: PreviewProvider {
    static var previews: some View {
        NavigationView {
            SubscriptionView()
        }
    }
}

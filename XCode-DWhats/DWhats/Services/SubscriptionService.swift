//
//  SubscriptionService.swift
//  DWhats
//
//  StoreKit 2: suscripciones (Fase 5). Product IDs según PLAN: dwhats_premium_monthly, dwhats_premium_yearly.
//

import Foundation
import StoreKit

enum SubscriptionService {
    static let productIdMonthly = "dwhats_premium_monthly"
    static let productIdYearly = "dwhats_premium_yearly"
    private static let productIds: Set<String> = [productIdMonthly, productIdYearly]

    private static var cachedProducts: [Product] = []
    private static var premiumCheckTask: Task<Bool, Never>?

    /// Estado premium: tiene suscripción activa (no revocada y no caducada).
    static var isPremium: Bool {
        get async {
            for await result in Transaction.currentEntitlements {
                guard case .verified(let tx) = result else { continue }
                if productIds.contains(tx.productID) {
                    if let date = tx.expirationDate, date > Date() { return true }
                    if tx.expirationDate == nil { return true }
                }
            }
            return false
        }
    }

    /// Versión síncrona para uso desde código que no es async (p. ej. OcrUsageManager). Usa valor en caché; llamar a refreshPremiumStatus() al abrir la app o tras compra/restore.
    private static var _cachedIsPremium = false
    static func getCachedIsPremium() -> Bool { _cachedIsPremium }
    static func refreshPremiumStatus() {
        premiumCheckTask?.cancel()
        premiumCheckTask = Task {
            let value = await isPremium
            await MainActor.run { _cachedIsPremium = value }
            return value
        }
    }

    static func loadProducts() async -> [Product] {
        do {
            let products = try await Product.products(for: Array(productIds))
            await MainActor.run { cachedProducts = products }
            return products
        } catch {
            print("SubscriptionService: loadProducts failed \(error)")
            return []
        }
    }

    static func productMonthly() -> Product? {
        cachedProducts.first { $0.id == productIdMonthly }
    }
    static func productYearly() -> Product? {
        cachedProducts.first { $0.id == productIdYearly }
    }

    static func purchase(_ product: Product) async -> Bool {
        do {
            let result = try await product.purchase()
            switch result {
            case .success(let verification):
                switch verification {
                case .verified:
                    refreshPremiumStatus()
                    return true
                case .unverified:
                    return false
                }
            case .userCancelled:
                return false
            case .pending:
                return false
            @unknown default:
                return false
            }
        } catch {
            print("SubscriptionService: purchase failed \(error)")
            return false
        }
    }

    static func purchaseMonthly() async -> Bool {
        guard let p = productMonthly() else { return false }
        return await purchase(p)
    }
    static func purchaseYearly() async -> Bool {
        guard let p = productYearly() else { return false }
        return await purchase(p)
    }

    static func restorePurchases() async -> Bool {
        do {
            try await AppStore.sync()
            refreshPremiumStatus()
            return await isPremium
        } catch {
            print("SubscriptionService: restore failed \(error)")
            return false
        }
    }
}

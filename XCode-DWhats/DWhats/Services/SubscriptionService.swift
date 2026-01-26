//
//  SubscriptionService.swift
//  DWhats
//
//  StoreKit 2: suscripciones (Fase 5). Stub.
//

import Foundation

enum SubscriptionService {
    static var isPremium: Bool { false }

    static func loadProducts() async { }
    static func purchaseMonthly() async -> Bool { false }
    static func purchaseYearly() async -> Bool { false }
    static func restorePurchases() async -> Bool { false }
}

//
//  OcrUsageManager.swift
//  DWhats
//
//  Modelo freemium unificado:
//  - Trial: 15 días con usos ilimitados (OCR, pegar/clipboard, teclear/abrir chat).
//  - Post-trial (sin Premium): máximo 5 usos al mes en total entre esas acciones.
//  - Premium (suscripción activa): ilimitado.
//

import Foundation

/// Origen / tipo de acción que consume el cupo freemium.
enum UsageKind {
    case ocr
    case clipboard
    case typed
}

enum OcrUsageManager {
    private static let keyTrialStart = "ocr_trial_start"
    private static let keyMonthlyCount = "usage_monthly_count"
    private static let keyMonthlyPeriod = "usage_monthly_period"

    private static let trialDurationDays: Double = 15
    private static let freeMonthlyLimit = 5

    // MARK: - Consultas

    /// Se puede usar una acción freemium si es Premium, está en trial o quedan usos del mes.
    static var canUse: Bool {
        if SubscriptionService.getCachedIsPremium() { return true }
        if isInTrial { return true }
        return remainingMonthlyUses > 0
    }

    /// Alias histórico (OCR y resto de cupo unificado).
    static var canUseOcr: Bool { canUse }

    /// Días restantes de prueba; -1 si es Premium.
    static var remainingTrialDays: Int {
        if SubscriptionService.getCachedIsPremium() { return -1 }
        let remaining = trialRemainingInterval / (24 * 60 * 60)
        return max(0, Int(ceil(remaining)))
    }

    /// Usos gratis restantes este mes (post-trial). -1 si Premium o en trial (ilimitado).
    static var remainingMonthlyUses: Int {
        if SubscriptionService.getCachedIsPremium() { return -1 }
        if isInTrial { return -1 }
        ensureMonthReset()
        return max(0, freeMonthlyLimit - monthlyCount)
    }

    /// True mientras el trial de 15 días esté activo (y no sea Premium).
    static var isInTrial: Bool {
        if SubscriptionService.getCachedIsPremium() { return false }
        return trialRemainingInterval > 0
    }

    /// Clave de localización adecuada cuando se bloquea por límite.
    static var limitReachedMessageKey: String {
        "usage_limit_reached"
    }

    // MARK: - Consumo

    /// Intenta consumir un uso del cupo unificado.
    /// Premium / trial: siempre true y no contabiliza.
    /// Post-trial: incrementa el contador mensual si hay cupo.
    @discardableResult
    static func consume(_ kind: UsageKind) -> Bool {
        _ = kind // tipificado para callers; el cupo es único
        if SubscriptionService.getCachedIsPremium() { return true }
        if isInTrial { return true }

        ensureMonthReset()
        guard monthlyCount < freeMonthlyLimit else { return false }
        setMonthlyCount(monthlyCount + 1)
        return true
    }

    /// Alias histórico: consume un uso OCR (mismo cupo).
    @discardableResult
    static func useOcr() -> Bool {
        consume(.ocr)
    }

    // MARK: - Trial

    private static var trialRemainingInterval: TimeInterval {
        let start = trialStartDate()
        let end = start.addingTimeInterval(trialDurationDays * 24 * 60 * 60)
        return end.timeIntervalSinceNow
    }

    /// Recupera (o inicializa) la fecha de inicio de la prueba.
    private static func trialStartDate() -> Date {
        let defaults = UserDefaults.standard
        if let ts = defaults.object(forKey: keyTrialStart) as? TimeInterval {
            return Date(timeIntervalSince1970: ts)
        }
        let now = Date()
        defaults.set(now.timeIntervalSince1970, forKey: keyTrialStart)
        return now
    }

    // MARK: - Contador mensual

    private static func ensureMonthReset() {
        let period = currentPeriodKey()
        let defaults = UserDefaults.standard
        let stored = defaults.string(forKey: keyMonthlyPeriod)
        if stored != period {
            defaults.set(period, forKey: keyMonthlyPeriod)
            defaults.set(0, forKey: keyMonthlyCount)
        }
    }

    private static var monthlyCount: Int {
        ensureMonthReset()
        return UserDefaults.standard.integer(forKey: keyMonthlyCount)
    }

    private static func setMonthlyCount(_ value: Int) {
        ensureMonthReset()
        UserDefaults.standard.set(value, forKey: keyMonthlyCount)
    }

    private static func currentPeriodKey() -> String {
        let comps = Calendar.current.dateComponents([.year, .month], from: Date())
        let year = comps.year ?? 0
        let month = comps.month ?? 0
        return String(format: "%04d-%02d", year, month)
    }
}

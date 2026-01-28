//
//  OcrUsageManager.swift
//  DWhats
//
//  Límite 5 OCR gratis/mes; premium ilimitado (equivalente OcrUsageManager Android).
//

import Foundation

enum OcrUsageManager {
    private static let keyTrialStart = "ocr_trial_start"
    private static let trialDurationDays: Double = 7

    /// Se puede usar OCR si el usuario es Premium o si la prueba de 7 días sigue activa.
    static var canUseOcr: Bool {
        if SubscriptionService.getCachedIsPremium() { return true }
        return isInTrial
    }

    /// Días restantes de prueba; -1 si es Premium.
    static var remainingTrialDays: Int {
        if SubscriptionService.getCachedIsPremium() { return -1 }
        let remaining = trialRemainingInterval / (24 * 60 * 60)
        return max(0, Int(ceil(remaining)))
    }

    /// No lleva conteo de usos; devuelve false solo si no es Premium y la prueba ha terminado.
    @discardableResult
    static func useOcr() -> Bool {
        if SubscriptionService.getCachedIsPremium() { return true }
        return isInTrial
    }

    private static var isInTrial: Bool {
        let remaining = trialRemainingInterval
        return remaining > 0
    }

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
}

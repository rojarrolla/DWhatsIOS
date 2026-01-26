//
//  WhatsAppHelper.swift
//  DWhats
//
//  Equivalente a WhatsAppUtils.kt: wa.me, whatsapp://, validación de número
//

import UIKit

enum WhatsAppOpenResult {
    case success
    case invalidNumber
    case limitReached
    case error
}

enum WhatsAppHelper {

    private static let waMeURL = "https://wa.me"
    private static let whatsAppScheme = "whatsapp://send"

    // MARK: - Validación (equivalente a WhatsAppUtils)

    static func cleanPhoneNumber(_ phoneNumber: String) -> String {
        phoneNumber.replacingOccurrences(of: "[^0-9]", with: "", options: .regularExpression)
    }

    static func isValidPhoneNumber(_ phoneNumber: String) -> Bool {
        let clean = cleanPhoneNumber(phoneNumber)
        return clean.count >= 8 && clean.count <= 15
    }

    static func formatPhoneNumber(_ phoneNumber: String, countryDialCode: String = "") -> String {
        let clean = cleanPhoneNumber(phoneNumber)
        if !countryDialCode.isEmpty, !clean.hasPrefix(countryDialCode) {
            return countryDialCode + clean
        }
        return clean
    }

    // MARK: - Detección WhatsApp (canOpenURL; no hay PackageManager en iOS)

    static func canOpenWhatsApp() -> Bool {
        if let url = URL(string: "\(waMeURL)/1") {
            return UIApplication.shared.canOpenURL(url)
        }
        return false
    }

    // MARK: - Construcción de URLs

    /// Construye la URL `whatsapp://send?phone=...` (y opcionalmente `&text=...`).
    static func whatsAppSchemeURL(for phoneNumber: String, message: String? = nil) -> String {
        let clean = cleanPhoneNumber(phoneNumber)
        var s = "\(whatsAppScheme)?phone=\(clean)"
        if let text = message, !text.isEmpty, let encoded = text.addingPercentEncoding(withAllowedCharacters: .urlQueryAllowed) {
            s += "&text=\(encoded)"
        }
        return s
    }

    // MARK: - Abrir chat

    /// Abre WhatsApp: intenta wa.me y, si falla, whatsapp://send?phone=...
    static func openWhatsApp(phoneNumber: String, message: String? = nil) -> WhatsAppOpenResult {
        let clean = cleanPhoneNumber(phoneNumber)
        guard isValidPhoneNumber(clean) else { return .invalidNumber }

        // 1) Intentar https://wa.me/{número}
        var urlString = "\(waMeURL)/\(clean)"
        if let text = message, !text.isEmpty, let encoded = text.addingPercentEncoding(withAllowedCharacters: .urlQueryAllowed) {
            urlString += "?text=\(encoded)"
        }
        if let url = URL(string: urlString), UIApplication.shared.canOpenURL(url) {
            UIApplication.shared.open(url)
            return .success
        }

        // 2) Fallback: whatsapp://send?phone=...
        let fallback = whatsAppSchemeURL(for: phoneNumber, message: message)
        if let url = URL(string: fallback), UIApplication.shared.canOpenURL(url) {
            UIApplication.shared.open(url)
            return .success
        }
        return .error
    }

    /// URL para compartir o copiar (wa.me)
    static func waMeURL(for phoneNumber: String) -> String {
        let clean = cleanPhoneNumber(phoneNumber)
        return "\(waMeURL)/\(clean)"
    }

    /// Copia el enlace wa.me al portapapeles
    static func copyLinkToClipboard(phoneNumber: String) {
        UIPasteboard.general.string = waMeURL(for: phoneNumber)
    }
}

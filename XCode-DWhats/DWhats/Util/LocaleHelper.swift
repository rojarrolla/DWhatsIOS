//
//  LocaleHelper.swift
//  DWhats
//
//  Equivalente a LocaleUtils.kt: idioma guardado, isEnglish
//

import Foundation

enum LocaleHelper {
    private static let key = "selected_language"

    static func saveLanguage(_ code: String) {
        UserDefaults.standard.set(code, forKey: key)
    }

    static func getLanguage() -> String {
        UserDefaults.standard.string(forKey: key) ?? "en"
    }

    static var isEnglish: Bool { getLanguage() == "en" }
}

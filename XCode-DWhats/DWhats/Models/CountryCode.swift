//
//  CountryCode.swift
//  DWhats
//

import Foundation

struct CountryCode: Identifiable, Hashable {
    let id = UUID()
    let name: String
    let code: String
    let dialCode: String
    let flag: String

    func hash(into hasher: inout Hasher) { hasher.combine(code) }
    static func == (lhs: CountryCode, rhs: CountryCode) -> Bool { lhs.code == rhs.code }
}

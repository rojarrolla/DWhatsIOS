//
//  CountryCodeData.swift
//  DWhats
//
//  Equivalente a CountryCodeUtils.kt - listas de países por continente
//

import Foundation

enum CountryCodeData {

    static let northAmerica: [CountryCode] = [
        CountryCode(name: "United States", code: "US", dialCode: "1", flag: "🇺🇸"),
        CountryCode(name: "Canada", code: "CA", dialCode: "1", flag: "🇨🇦"),
        CountryCode(name: "Mexico", code: "MX", dialCode: "52", flag: "🇲🇽"),
        CountryCode(name: "Puerto Rico", code: "PR", dialCode: "1", flag: "🇵🇷"),
        CountryCode(name: "Dominican Republic", code: "DO", dialCode: "1", flag: "🇩🇴"),
        CountryCode(name: "Cuba", code: "CU", dialCode: "53", flag: "🇨🇺"),
        CountryCode(name: "Jamaica", code: "JM", dialCode: "1", flag: "🇯🇲"),
        CountryCode(name: "Haiti", code: "HT", dialCode: "509", flag: "🇭🇹"),
        CountryCode(name: "Trinidad and Tobago", code: "TT", dialCode: "1", flag: "🇹🇹"),
        CountryCode(name: "Bahamas", code: "BS", dialCode: "1", flag: "🇧🇸")
    ]

    static let southAmerica: [CountryCode] = [
        CountryCode(name: "Brazil", code: "BR", dialCode: "55", flag: "🇧🇷"),
        CountryCode(name: "Argentina", code: "AR", dialCode: "54", flag: "🇦🇷"),
        CountryCode(name: "Colombia", code: "CO", dialCode: "57", flag: "🇨🇴"),
        CountryCode(name: "Peru", code: "PE", dialCode: "51", flag: "🇵🇪"),
        CountryCode(name: "Venezuela", code: "VE", dialCode: "58", flag: "🇻🇪"),
        CountryCode(name: "Chile", code: "CL", dialCode: "56", flag: "🇨🇱"),
        CountryCode(name: "Ecuador", code: "EC", dialCode: "593", flag: "🇪🇨"),
        CountryCode(name: "Bolivia", code: "BO", dialCode: "591", flag: "🇧🇴"),
        CountryCode(name: "Paraguay", code: "PY", dialCode: "595", flag: "🇵🇾"),
        CountryCode(name: "Uruguay", code: "UY", dialCode: "598", flag: "🇺🇾"),
        CountryCode(name: "Guyana", code: "GY", dialCode: "592", flag: "🇬🇾"),
        CountryCode(name: "Suriname", code: "SR", dialCode: "597", flag: "🇸🇷")
    ]

    static let europe: [CountryCode] = [
        CountryCode(name: "Spain", code: "ES", dialCode: "34", flag: "🇪🇸"),
        CountryCode(name: "United Kingdom", code: "GB", dialCode: "44", flag: "🇬🇧"),
        CountryCode(name: "France", code: "FR", dialCode: "33", flag: "🇫🇷"),
        CountryCode(name: "Germany", code: "DE", dialCode: "49", flag: "🇩🇪"),
        CountryCode(name: "Italy", code: "IT", dialCode: "39", flag: "🇮🇹"),
        CountryCode(name: "Netherlands", code: "NL", dialCode: "31", flag: "🇳🇱"),
        CountryCode(name: "Belgium", code: "BE", dialCode: "32", flag: "🇧🇪"),
        CountryCode(name: "Switzerland", code: "CH", dialCode: "41", flag: "🇨🇭"),
        CountryCode(name: "Austria", code: "AT", dialCode: "43", flag: "🇦🇹"),
        CountryCode(name: "Portugal", code: "PT", dialCode: "351", flag: "🇵🇹"),
        CountryCode(name: "Sweden", code: "SE", dialCode: "46", flag: "🇸🇪"),
        CountryCode(name: "Norway", code: "NO", dialCode: "47", flag: "🇳🇴"),
        CountryCode(name: "Denmark", code: "DK", dialCode: "45", flag: "🇩🇰"),
        CountryCode(name: "Finland", code: "FI", dialCode: "358", flag: "🇫🇮"),
        CountryCode(name: "Poland", code: "PL", dialCode: "48", flag: "🇵🇱"),
        CountryCode(name: "Russia", code: "RU", dialCode: "7", flag: "🇷🇺"),
        CountryCode(name: "Ukraine", code: "UA", dialCode: "380", flag: "🇺🇦"),
        CountryCode(name: "Greece", code: "GR", dialCode: "30", flag: "🇬🇷"),
        CountryCode(name: "Turkey", code: "TR", dialCode: "90", flag: "🇹🇷")
    ]

    static let asia: [CountryCode] = [
        CountryCode(name: "China", code: "CN", dialCode: "86", flag: "🇨🇳"),
        CountryCode(name: "Japan", code: "JP", dialCode: "81", flag: "🇯🇵"),
        CountryCode(name: "South Korea", code: "KR", dialCode: "82", flag: "🇰🇷"),
        CountryCode(name: "India", code: "IN", dialCode: "91", flag: "🇮🇳"),
        CountryCode(name: "Indonesia", code: "ID", dialCode: "62", flag: "🇮🇩"),
        CountryCode(name: "Thailand", code: "TH", dialCode: "66", flag: "🇹🇭"),
        CountryCode(name: "Malaysia", code: "MY", dialCode: "60", flag: "🇲🇾"),
        CountryCode(name: "Singapore", code: "SG", dialCode: "65", flag: "🇸🇬"),
        CountryCode(name: "Philippines", code: "PH", dialCode: "63", flag: "🇵🇭"),
        CountryCode(name: "Vietnam", code: "VN", dialCode: "84", flag: "🇻🇳"),
        CountryCode(name: "Pakistan", code: "PK", dialCode: "92", flag: "🇵🇰"),
        CountryCode(name: "Bangladesh", code: "BD", dialCode: "880", flag: "🇧🇩"),
        CountryCode(name: "Sri Lanka", code: "LK", dialCode: "94", flag: "🇱🇰"),
        CountryCode(name: "Israel", code: "IL", dialCode: "972", flag: "🇮🇱"),
        CountryCode(name: "Saudi Arabia", code: "SA", dialCode: "966", flag: "🇸🇦"),
        CountryCode(name: "United Arab Emirates", code: "AE", dialCode: "971", flag: "🇦🇪"),
        CountryCode(name: "Iran", code: "IR", dialCode: "98", flag: "🇮🇷"),
        CountryCode(name: "Iraq", code: "IQ", dialCode: "964", flag: "🇮🇶"),
        CountryCode(name: "Kuwait", code: "KW", dialCode: "965", flag: "🇰🇼"),
        CountryCode(name: "Qatar", code: "QA", dialCode: "974", flag: "🇶🇦")
    ]

    static let centralAmerica: [CountryCode] = [
        CountryCode(name: "Guatemala", code: "GT", dialCode: "502", flag: "🇬🇹"),
        CountryCode(name: "Honduras", code: "HN", dialCode: "504", flag: "🇭🇳"),
        CountryCode(name: "El Salvador", code: "SV", dialCode: "503", flag: "🇸🇻"),
        CountryCode(name: "Nicaragua", code: "NI", dialCode: "505", flag: "🇳🇮"),
        CountryCode(name: "Costa Rica", code: "CR", dialCode: "506", flag: "🇨🇷"),
        CountryCode(name: "Panama", code: "PA", dialCode: "507", flag: "🇵🇦"),
        CountryCode(name: "Belize", code: "BZ", dialCode: "501", flag: "🇧🇿")
    ]

    static let all: [CountryCode] = northAmerica + southAmerica + europe + asia + centralAmerica

    static let continents: [(key: String, countries: [CountryCode])] = [
        ("north_america", northAmerica),
        ("south_america", southAmerica),
        ("europe", europe),
        ("asia", asia),
        ("central_america", centralAmerica)
    ]

    static func getDefault() -> CountryCode {
        CountryCode(name: "United States", code: "US", dialCode: "1", flag: "🇺🇸")
    }

    static func get(byCode code: String) -> CountryCode? {
        all.first { $0.code == code }
    }

    static func get(byDialCode dialCode: String) -> CountryCode? {
        all.first { $0.dialCode == dialCode }
    }

    static func search(_ query: String) -> [CountryCode] {
        let q = query.lowercased()
        return all.filter {
            $0.name.lowercased().contains(q) ||
            $0.code.lowercased().contains(q) ||
            $0.dialCode.contains(q)
        }
    }

    static func localizedName(for code: String, isEnglish: Bool) -> String {
        if isEnglish {
            switch code {
                case "US": return "United States"
                case "CA": return "Canada"
                case "MX": return "Mexico"
                case "PR": return "Puerto Rico"
                case "DO": return "Dominican Republic"
                case "CU": return "Cuba"
                case "JM": return "Jamaica"
                case "HT": return "Haiti"
                case "TT": return "Trinidad and Tobago"
                case "BS": return "Bahamas"
                case "BR": return "Brazil"
                case "AR": return "Argentina"
                case "CO": return "Colombia"
                case "PE": return "Peru"
                case "VE": return "Venezuela"
                case "CL": return "Chile"
                case "EC": return "Ecuador"
                case "BO": return "Bolivia"
                case "PY": return "Paraguay"
                case "UY": return "Uruguay"
                case "GY": return "Guyana"
                case "SR": return "Suriname"
                case "ES": return "Spain"
                case "GB": return "United Kingdom"
                case "FR": return "France"
                case "DE": return "Germany"
                case "IT": return "Italy"
                case "NL": return "Netherlands"
                case "BE": return "Belgium"
                case "CH": return "Switzerland"
                case "AT": return "Austria"
                case "PT": return "Portugal"
                case "SE": return "Sweden"
                case "NO": return "Norway"
                case "DK": return "Denmark"
                case "FI": return "Finland"
                case "PL": return "Poland"
                case "RU": return "Russia"
                case "UA": return "Ukraine"
                case "GR": return "Greece"
                case "TR": return "Turkey"
                case "CN": return "China"
                case "JP": return "Japan"
                case "KR": return "South Korea"
                case "IN": return "India"
                case "ID": return "Indonesia"
                case "TH": return "Thailand"
                case "MY": return "Malaysia"
                case "SG": return "Singapore"
                case "PH": return "Philippines"
                case "VN": return "Vietnam"
                case "PK": return "Pakistan"
                case "BD": return "Bangladesh"
                case "LK": return "Sri Lanka"
                case "IL": return "Israel"
                case "SA": return "Saudi Arabia"
                case "AE": return "United Arab Emirates"
                case "IR": return "Iran"
                case "IQ": return "Iraq"
                case "KW": return "Kuwait"
                case "QA": return "Qatar"
                case "GT": return "Guatemala"
                case "HN": return "Honduras"
                case "SV": return "El Salvador"
                case "NI": return "Nicaragua"
                case "CR": return "Costa Rica"
                case "PA": return "Panama"
                case "BZ": return "Belize"
                case "CUSTOM": return "Custom"
                default: return "Unknown"
            }
        } else {
            switch code {
                case "US": return "Estados Unidos"
                case "CA": return "Canadá"
                case "MX": return "México"
                case "PR": return "Puerto Rico"
                case "DO": return "República Dominicana"
                case "CU": return "Cuba"
                case "JM": return "Jamaica"
                case "HT": return "Haití"
                case "TT": return "Trinidad y Tobago"
                case "BS": return "Bahamas"
                case "BR": return "Brasil"
                case "AR": return "Argentina"
                case "CO": return "Colombia"
                case "PE": return "Perú"
                case "VE": return "Venezuela"
                case "CL": return "Chile"
                case "EC": return "Ecuador"
                case "BO": return "Bolivia"
                case "PY": return "Paraguay"
                case "UY": return "Uruguay"
                case "GY": return "Guyana"
                case "SR": return "Surinam"
                case "ES": return "España"
                case "GB": return "Reino Unido"
                case "FR": return "Francia"
                case "DE": return "Alemania"
                case "IT": return "Italia"
                case "NL": return "Países Bajos"
                case "BE": return "Bélgica"
                case "CH": return "Suiza"
                case "AT": return "Austria"
                case "PT": return "Portugal"
                case "SE": return "Suecia"
                case "NO": return "Noruega"
                case "DK": return "Dinamarca"
                case "FI": return "Finlandia"
                case "PL": return "Polonia"
                case "RU": return "Rusia"
                case "UA": return "Ucrania"
                case "GR": return "Grecia"
                case "TR": return "Turquía"
                case "CN": return "China"
                case "JP": return "Japón"
                case "KR": return "Corea del Sur"
                case "IN": return "India"
                case "ID": return "Indonesia"
                case "TH": return "Tailandia"
                case "MY": return "Malasia"
                case "SG": return "Singapur"
                case "PH": return "Filipinas"
                case "VN": return "Vietnam"
                case "PK": return "Pakistán"
                case "BD": return "Bangladés"
                case "LK": return "Sri Lanka"
                case "IL": return "Israel"
                case "SA": return "Arabia Saudita"
                case "AE": return "Emiratos Árabes Unidos"
                case "IR": return "Irán"
                case "IQ": return "Irak"
                case "KW": return "Kuwait"
                case "QA": return "Qatar"
                case "GT": return "Guatemala"
                case "HN": return "Honduras"
                case "SV": return "El Salvador"
                case "NI": return "Nicaragua"
                case "CR": return "Costa Rica"
                case "PA": return "Panamá"
                case "BZ": return "Belice"
                case "CUSTOM": return "Personalizado"
                default: return "Desconocido"
            }
        }
    }
}

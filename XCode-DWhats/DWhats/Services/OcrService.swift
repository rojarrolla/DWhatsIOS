//
//  OcrService.swift
//  DWhats
//
//  OCR: Vision VNRecognizeTextRequest + extracción de números (Fase 4).
//

import UIKit
import Vision

enum OcrService {

    /// Extrae números de teléfono válidos de una imagen (Vision + regex + WhatsAppHelper).
    static func extractPhoneNumbers(from image: UIImage) async -> [String] {
        guard let cgImage = image.cgImage else { return [] }
        return await withCheckedContinuation { continuation in
            let request = VNRecognizeTextRequest { request, error in
                var result: [String] = []
                defer { continuation.resume(returning: result) }
                if let error = error {
                    print("OcrService: Vision error \(error)")
                    return
                }
                guard let observations = request.results as? [VNRecognizedTextObservation] else { return }
                for obs in observations {
                    guard let top = obs.topCandidates(1).first?.string else { continue }
                    result.append(contentsOf: Self.extractPhoneNumbers(from: top))
                }
            }
            request.recognitionLevel = .accurate
            request.usesLanguageCorrection = false
            let handler = VNImageRequestHandler(cgImage: cgImage, options: [:])
            do {
                try handler.perform([request])
            } catch {
                print("OcrService: perform error \(error)")
            }
        }
    }

    /// Regex + validación: extrae candidatos de un texto y devuelve solo números válidos (WhatsAppHelper).
    private static func extractPhoneNumbers(from text: String) -> [String] {
        // Candidatos: secuencias con dígitos, +, espacios, guiones, paréntesis
        let pattern = #"[+]?[\d][\d\s\-()]{6,20}[\d]"#
        guard let regex = try? NSRegularExpression(pattern: pattern) else { return [] }
        let range = NSRange(text.startIndex..., in: text)
        let matches = regex.matches(in: text, range: range)
        var seen = Set<String>()
        var out: [String] = []
        for m in matches {
            guard let r = Range(m.range, in: text) else { continue }
            let raw = String(text[r])
            let clean = WhatsAppHelper.cleanPhoneNumber(raw)
            guard clean.count >= 8, clean.count <= 15, !seen.contains(clean) else { continue }
            seen.insert(clean)
            if WhatsAppHelper.isValidPhoneNumber(clean) {
                out.append(clean)
            }
        }
        return out
    }
}

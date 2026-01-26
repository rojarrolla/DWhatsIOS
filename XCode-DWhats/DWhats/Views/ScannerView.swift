//
//  ScannerView.swift
//  DWhats
//
//  OCR: AVFoundation + Vision (Fase 4). Placeholder.
//

import SwiftUI

struct ScannerView: View {
    var body: some View {
        VStack(spacing: 16) {
            Image(systemName: "camera.viewfinder")
                .font(.system(size: 60))
                .foregroundColor(.secondary)
            Text("scanner_title")
                .font(.headline)
            Text("scanner_instructions")
                .font(.caption)
                .foregroundColor(.secondary)
                .multilineTextAlignment(.center)
                .padding()
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .navigationTitle("scanner_title")
    }
}

struct ScannerView_Previews: PreviewProvider {
    static var previews: some View {
        NavigationView {
            ScannerView()
        }
    }
}

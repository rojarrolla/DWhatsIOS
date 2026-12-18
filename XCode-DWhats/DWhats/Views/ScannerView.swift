//
//  ScannerView.swift
//  DWhats
//
//  OCR: cámara + galería, Vision, cupo freemium unificado (Fase 4).
//

import SwiftUI
import UIKit
import PhotosUI

struct ScannerView: View {
    @State private var selectedImage: UIImage?
    @State private var extractedNumbers: [String] = []
    @State private var isExtracting = false
    @State private var showLimitAlert = false
    @State private var showGalleryPicker = false
    @State private var showCamera = false
    @State private var showSubscription = false

    var body: some View {
        List {
            Section(header: Text("scanner_instructions")) {
                Button(action: beginCameraScan) {
                    Label("scan_from_camera", systemImage: "camera.fill")
                }
                .disabled(!UIImagePickerController.isSourceTypeAvailable(.camera))
                Button(action: beginGalleryScan) {
                    Label("scan_from_gallery", systemImage: "photo.on.rectangle.angled")
                }
            }
            if isExtracting {
                Section {
                    HStack {
                        ProgressView()
                        Text("scanner_title").foregroundColor(.secondary)
                    }
                }
            }
            if !extractedNumbers.isEmpty {
                Section(header: Text("extracted_numbers")) {
                    ForEach(extractedNumbers, id: \.self) { number in
                        Button(action: { openWhatsApp(number) }) {
                            HStack {
                                Text(formatNumber(number))
                                Spacer()
                                Image(systemName: "message.fill")
                                    .foregroundColor(.secondary)
                            }
                        }
                    }
                }
            }
            if selectedImage != nil && !isExtracting && extractedNumbers.isEmpty {
                Section {
                    Text("no_numbers_found")
                        .foregroundColor(.secondary)
                }
            }
        }
        .navigationTitle("scanner_title")
        .sheet(isPresented: $showGalleryPicker) {
            PhotoPickerView(image: $selectedImage)
        }
        .fullScreenCover(isPresented: $showCamera) {
            CameraPickerView(image: $selectedImage)
        }
        .onChange(of: selectedImage) { newImage in
            guard let img = newImage else {
                extractedNumbers = []
                return
            }
            runOcr(on: img)
        }
        .alert("subscription_title", isPresented: $showLimitAlert) {
            Button("go_to_premium") { showSubscription = true }
            Button("cancel", role: .cancel) { }
        } message: {
            Text(LocalizedStringKey(OcrUsageManager.limitReachedMessageKey))
        }
        .sheet(isPresented: $showSubscription) {
            NavigationView {
                SubscriptionView()
                    .toolbar {
                        ToolbarItem(placement: .cancellationAction) {
                            Button("cancel") { showSubscription = false }
                        }
                    }
            }
        }
    }

    private func beginCameraScan() {
        guard OcrUsageManager.canUse else {
            showLimitAlert = true
            return
        }
        showCamera = true
    }

    private func beginGalleryScan() {
        guard OcrUsageManager.canUse else {
            showLimitAlert = true
            return
        }
        showGalleryPicker = true
    }

    private func runOcr(on image: UIImage) {
        // Cuenta el intento (éxito o no) contra el cupo unificado.
        guard OcrUsageManager.consume(.ocr) else {
            showLimitAlert = true
            selectedImage = nil
            return
        }
        isExtracting = true
        extractedNumbers = []
        Task {
            let numbers = await OcrService.extractPhoneNumbers(from: image)
            await MainActor.run {
                isExtracting = false
                extractedNumbers = numbers
            }
        }
    }

    private func openWhatsApp(_ number: String) {
        _ = WhatsAppHelper.openWhatsApp(phoneNumber: number, message: nil)
    }

    private func formatNumber(_ number: String) -> String {
        let clean = WhatsAppHelper.cleanPhoneNumber(number)
        if clean.count <= 10 { return clean }
        return "+" + clean
    }
}

// MARK: - Galería (PHPicker)

struct PhotoPickerView: UIViewControllerRepresentable {
    @Binding var image: UIImage?
    @Environment(\.dismiss) private var dismiss

    func makeUIViewController(context: Context) -> PHPickerViewController {
        var config = PHPickerConfiguration()
        config.filter = .images
        config.selectionLimit = 1
        let picker = PHPickerViewController(configuration: config)
        picker.delegate = context.coordinator
        return picker
    }

    func updateUIViewController(_ uiViewController: PHPickerViewController, context: Context) {}

    func makeCoordinator() -> Coordinator { Coordinator(self) }

    class Coordinator: NSObject, PHPickerViewControllerDelegate {
        let parent: PhotoPickerView
        init(_ parent: PhotoPickerView) { self.parent = parent }
        func picker(_ picker: PHPickerViewController, didFinishPicking results: [PHPickerResult]) {
            parent.dismiss()
            guard let provider = results.first?.itemProvider, provider.canLoadObject(ofClass: UIImage.self) else { return }
            provider.loadObject(ofClass: UIImage.self) { obj, _ in
                DispatchQueue.main.async {
                    self.parent.image = obj as? UIImage
                }
            }
        }
    }
}

// MARK: - Cámara (UIImagePickerController)

struct CameraPickerView: UIViewControllerRepresentable {
    @Binding var image: UIImage?
    @Environment(\.dismiss) private var dismiss

    func makeUIViewController(context: Context) -> UIImagePickerController {
        let picker = UIImagePickerController()
        picker.sourceType = .camera
        picker.delegate = context.coordinator
        return picker
    }

    func updateUIViewController(_ uiViewController: UIImagePickerController, context: Context) {}

    func makeCoordinator() -> Coordinator { Coordinator(self) }

    class Coordinator: NSObject, UIImagePickerControllerDelegate, UINavigationControllerDelegate {
        let parent: CameraPickerView
        init(_ parent: CameraPickerView) { self.parent = parent }
        func imagePickerController(_ picker: UIImagePickerController, didFinishPickingMediaWithInfo info: [UIImagePickerController.InfoKey: Any]) {
            parent.image = info[.originalImage] as? UIImage
            parent.dismiss()
        }
        func imagePickerControllerDidCancel(_ picker: UIImagePickerController) {
            parent.dismiss()
        }
    }
}

struct ScannerView_Previews: PreviewProvider {
    static var previews: some View {
        NavigationView {
            ScannerView()
        }
    }
}

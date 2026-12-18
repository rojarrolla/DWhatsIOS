//
//  ContentView.swift
//  DWhats
//
//  Pantalla principal: número, selector de país, plantilla opcional, Abrir chat. NavigationView (iOS 15)
//

import SwiftUI
import CoreData
import UIKit

/// Origen del número en la pantalla principal (afecta el cupo freemium).
private enum NumberEntrySource {
    case typed
    case clipboard
}

struct ContentView: View {
    @State private var numberText = ""
    @State private var numberSource: NumberEntrySource = .typed
    @State private var isApplyingPaste = false
    @State private var selectedCountry = CountryCodeData.getDefault()
    @State private var selectedTemplateObjectID: NSManagedObjectID?
    @State private var selectedTemplateName: String?
    @State private var showCountryPicker = false
    @State private var showTemplatePicker = false
    @State private var alertMessage: String?
    @State private var showAlert = false
    @State private var showLimitAlert = false
    @FocusState private var isNumberFieldFocused: Bool
    @State private var showHistory = false
    @State private var showTemplates = false
    @State private var showScannerFromMenu = false
    @State private var showSubscription = false
    @Environment(\.managedObjectContext) private var viewContext

    var body: some View {
        NavigationView {
            ZStack {
                Form {
                Section(header: Text("template_optional")) {
                    Button(action: { showTemplatePicker = true }) {
                        HStack {
                            Image(systemName: "bubble.left.and.bubble.right")
                                .foregroundColor(Color("BrandGreen"))
                            Text(selectedTemplateName ?? "no_template")
                                .foregroundColor(Color("BrandGreen"))
                            Spacer()
                            Image(systemName: "chevron.right")
                                .foregroundColor(.secondary)
                        }
                    }
                    .listRowBackground(Color("CardGreen"))
                }

                Section(header: Text("country_label")) {
                    Button(action: { showCountryPicker = true }) {
                        HStack {
                            Image(systemName: "location.fill")
                                .foregroundColor(Color("BrandGreen"))
                            Text(selectedCountry.flag)
                            Text(CountryCodeData.localizedName(for: selectedCountry.code, isEnglish: LocaleHelper.isEnglish))
                            Spacer()
                            Text("+\(selectedCountry.dialCode)")
                                .foregroundColor(.secondary)
                        }
                    }
                    .listRowBackground(Color("CardGreen"))
                }

                Section {
                    NavigationLink(destination: ScannerView()) {
                        HStack {
                            Image(systemName: "camera.fill")
                                .foregroundColor(Color("BrandGreen"))
                            Text("scanner_title")
                                .foregroundColor(Color("BrandGreen"))
                        }
                    }
                    .listRowBackground(Color("CardGreen"))
                }

                Section(header: Text("enter_number")) {
                    HStack {
                        Image(systemName: "phone.fill")
                            .foregroundColor(Color("BrandGreen"))
                        TextField("enter_number_hint", text: $numberText)
                            .keyboardType(.phonePad)
                            .foregroundColor(.primary)
                            .focused($isNumberFieldFocused)
                            .onChange(of: numberText) { _ in
                                // Edición manual → cuenta como tecleado (no clipboard).
                                if !isApplyingPaste {
                                    numberSource = .typed
                                }
                            }
                        Button(action: pasteFromClipboard) {
                            Image(systemName: "doc.on.clipboard")
                                .foregroundColor(Color("BrandGreen"))
                        }
                        .accessibilityLabel(Text("paste_from_clipboard"))
                    }
                    .listRowBackground(Color("CardGreen"))
                }

                Section {
                    Button(action: openChat) {
                        HStack {
                            Spacer()
                            Image(systemName: "bubble.left.and.bubble.right.fill")
                            Text("open_chat")
                            Spacer()
                        }
                        .padding(.vertical, 12)
                        .foregroundColor(.black)
                    }
                    .listRowBackground(numberText.trimmingCharacters(in: .whitespaces).isEmpty ? Color.gray.opacity(0.3) : Color("BrandGreen"))
                    .disabled(numberText.trimmingCharacters(in: .whitespaces).isEmpty)
                }
                .listRowInsets(EdgeInsets(top: 8, leading: 16, bottom: 8, trailing: 16))

                Section(header: HStack {
                    Image(systemName: "lightbulb.fill")
                        .foregroundColor(Color("BrandGreen"))
                    Text("tips_title")
                        .foregroundColor(Color("BrandGreen"))
                }) {
                    VStack(alignment: .leading, spacing: 8) {
                        tipRow("tip_country_number")
                        tipRow("tip_country_code")
                        tipRow("tip_no_contact")
                        tipRow("tip_templates")
                        tipRow("tip_history")
                    }
                    .padding(.vertical, 4)
                    .listRowBackground(Color("CardGreen"))
                }
            }
            .background(Color(.systemGroupedBackground))

                // Navegación programática: Menu no activa NavigationLink, así que usamos isActive
                Group {
                    NavigationLink(destination: HistoryView(), isActive: $showHistory) { EmptyView() }
                    NavigationLink(destination: TemplatesView(), isActive: $showTemplates) { EmptyView() }
                    NavigationLink(destination: ScannerView(), isActive: $showScannerFromMenu) { EmptyView() }
                    NavigationLink(destination: SubscriptionView(), isActive: $showSubscription) { EmptyView() }
                }
                .frame(width: 0, height: 0)
                .hidden()
            }
            .navigationTitle("app_name")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItemGroup(placement: .navigationBarTrailing) {
                    Menu {
                        Button(action: { showHistory = true }) { Text("history") }
                        Button(action: { showTemplates = true }) { Text("templates") }
                        Button(action: { showScannerFromMenu = true }) { Text("scanner_title") }
                        Button(action: { showSubscription = true }) { Text("subscription_title") }
                    } label: {
                        Image(systemName: "line.3.horizontal")
                    }
                    NavigationLink(destination: SettingsView()) {
                        Image(systemName: "gearshape")
                    }
                }
                ToolbarItemGroup(placement: .keyboard) {
                    Spacer()
                    Button(action: { isNumberFieldFocused = false }) {
                        Image(systemName: "chevron.down")
                            .foregroundColor(Color("BrandGreen"))
                    }
                }
            }
            .sheet(isPresented: $showCountryPicker) {
                CountryPickerView(selected: $selectedCountry)
            }
            .sheet(isPresented: $showTemplatePicker) {
                TemplatePickerSheet(
                    selectedObjectID: $selectedTemplateObjectID,
                    selectedName: $selectedTemplateName
                )
                .environment(\.managedObjectContext, viewContext)
            }
            .alert("app_name", isPresented: $showAlert) {
                Button("ok", role: .cancel) { }
            } message: {
                Text(LocalizedStringKey(alertMessage ?? ""))
            }
            .alert("subscription_title", isPresented: $showLimitAlert) {
                Button("go_to_premium") { showSubscription = true }
                Button("cancel", role: .cancel) { }
            } message: {
                Text(LocalizedStringKey(OcrUsageManager.limitReachedMessageKey))
            }
        }
        .navigationViewStyle(StackNavigationViewStyle())
    }

    private func pasteFromClipboard() {
        guard OcrUsageManager.canUse else {
            showLimitAlert = true
            return
        }
        guard let raw = UIPasteboard.general.string?.trimmingCharacters(in: .whitespacesAndNewlines),
              !raw.isEmpty else {
            alertMessage = "clipboard_empty"
            showAlert = true
            return
        }
        let digits = WhatsAppHelper.cleanPhoneNumber(raw)
        guard !digits.isEmpty else {
            alertMessage = "clipboard_no_number"
            showAlert = true
            return
        }
        isApplyingPaste = true
        numberSource = .clipboard
        numberText = digits
        DispatchQueue.main.async {
            numberSource = .clipboard
            isApplyingPaste = false
        }
    }

    private func openChat() {
        let n = numberText.trimmingCharacters(in: .whitespaces)
        guard !n.isEmpty else {
            alertMessage = "please_enter_number"
            showAlert = true
            return
        }
        let formatted = WhatsAppHelper.formatPhoneNumber(n, countryDialCode: selectedCountry.dialCode)
        guard WhatsAppHelper.isValidPhoneNumber(formatted) else {
            alertMessage = "error_invalid_number"
            showAlert = true
            return
        }

        let kind: UsageKind = (numberSource == .clipboard) ? .clipboard : .typed
        guard OcrUsageManager.consume(kind) else {
            showLimitAlert = true
            return
        }

        let templateMessage = selectedTemplateObjectID.flatMap { id in
            MessageTemplateRepository.getByObjectID(viewContext, id: id)?.value(forKey: "message") as? String
        }
        let result = WhatsAppHelper.openWhatsApp(phoneNumber: formatted, message: templateMessage)
        switch result {
        case .success:
            saveToHistory(formatted, countryCode: selectedCountry.dialCode)
            if let id = selectedTemplateObjectID, let obj = MessageTemplateRepository.getByObjectID(viewContext, id: id) {
                MessageTemplateRepository.incrementUseCount(viewContext, template: obj)
            }
            numberText = ""
            numberSource = .typed
            selectedTemplateObjectID = nil
            selectedTemplateName = nil
        case .invalidNumber:
            alertMessage = "error_invalid_number"
            showAlert = true
        case .limitReached:
            showLimitAlert = true
        case .error:
            alertMessage = "whatsapp_not_found"
            showAlert = true
        }
    }

    private func saveToHistory(_ fullNumber: String, countryCode: String) {
        PhoneNumberRepository.addOrUpdate(viewContext, number: fullNumber, countryCode: countryCode)
    }

    private func tipRow(_ key: String) -> some View {
        HStack(alignment: .top, spacing: 8) {
            Text("•")
                .foregroundColor(Color("BrandGreen"))
            Text(LocalizedStringKey(key))
                .font(.subheadline)
                .foregroundColor(.primary)
        }
    }
}

// MARK: - Selector de país

struct CountryPickerView: View {
    @Binding var selected: CountryCode
    @Environment(\.dismiss) private var dismiss
    @State private var continent: String = "north_america"
    @State private var searchText = ""

    private var filtered: [CountryCode] {
        if searchText.isEmpty {
            return (CountryCodeData.continents.first { $0.key == continent })?.countries ?? []
        }
        return CountryCodeData.search(searchText)
    }

    var body: some View {
        NavigationView {
            List {
                if !searchText.isEmpty {
                    ForEach(filtered) { c in
                        row(c)
                    }
                } else {
                    Picker("", selection: $continent) {
                        Text("north_america").tag("north_america")
                        Text("south_america").tag("south_america")
                        Text("europe").tag("europe")
                        Text("asia").tag("asia")
                        Text("central_america").tag("central_america")
                    }
                    .pickerStyle(MenuPickerStyle())
                    ForEach(filtered) { c in
                        row(c)
                    }
                }
            }
            .searchable(text: $searchText, prompt: "search_country")
            .navigationTitle("select_country")
            .toolbar {
                ToolbarItem(placement: .cancellationAction) {
                    Button("cancel") { dismiss() }
                }
            }
        }
        .onAppear { continent = continentFor(selected) }
    }

    private func continentFor(_ c: CountryCode) -> String {
        for (key, countries) in CountryCodeData.continents {
            if countries.contains(where: { $0.code == c.code }) { return key }
        }
        return "north_america"
    }

    private func row(_ c: CountryCode) -> some View {
        Button(action: {
            selected = c
            dismiss()
        }) {
            HStack {
                Text(c.flag)
                Text(CountryCodeData.localizedName(for: c.code, isEnglish: LocaleHelper.isEnglish))
                Spacer()
                Text("+\(c.dialCode)")
                    .foregroundColor(.secondary)
            }
        }
    }
}

// MARK: - Selector de plantilla

struct TemplatePickerSheet: View {
    @Binding var selectedObjectID: NSManagedObjectID?
    @Binding var selectedName: String?
    @Environment(\.managedObjectContext) private var viewContext
    @Environment(\.dismiss) private var dismiss

    private var templates: [NSManagedObject] {
        MessageTemplateRepository.getAll(viewContext)
    }

    var body: some View {
        NavigationView {
            List {
                Button(action: {
                    selectedObjectID = nil
                    selectedName = nil
                    dismiss()
                }) {
                    HStack {
                        Text("no_template")
                        Spacer()
                        if selectedObjectID == nil { Image(systemName: "checkmark").foregroundColor(.accentColor) }
                    }
                }
                ForEach(templates, id: \.objectID) { obj in
                    let name = obj.value(forKey: "name") as? String ?? ""
                    Button(action: {
                        selectedObjectID = obj.objectID
                        selectedName = name
                        dismiss()
                    }) {
                        HStack {
                            VStack(alignment: .leading, spacing: 2) {
                                Text(name).font(.headline)
                                if let msg = obj.value(forKey: "message") as? String, !msg.isEmpty {
                                    Text(msg).font(.caption).foregroundColor(.secondary).lineLimit(1)
                                }
                            }
                            Spacer()
                            if selectedObjectID == obj.objectID { Image(systemName: "checkmark").foregroundColor(.accentColor) }
                        }
                    }
                }
            }
            .navigationTitle("message_templates")
            .toolbar {
                ToolbarItem(placement: .cancellationAction) {
                    Button("cancel") { dismiss() }
                }
            }
        }
    }
}

struct ContentView_Previews: PreviewProvider {
    static var previews: some View {
        ContentView()
            .environment(\.managedObjectContext, PersistenceController.shared.container.viewContext)
    }
}

//
//  ContentView.swift
//  DWhats
//
//  Pantalla principal: número, selector de país, Abrir chat. NavigationView (iOS 15)
//

import SwiftUI

struct ContentView: View {
    @State private var numberText = ""
    @State private var selectedCountry = CountryCodeData.getDefault()
    @State private var selectedTemplate: String?
    @State private var showCountryPicker = false
    @State private var showTemplatePicker = false
    @State private var alertMessage: String?
    @State private var showAlert = false
    @Environment(\.managedObjectContext) private var viewContext

    var body: some View {
        NavigationView {
            Form {
                Section(header: Text("country_label")) {
                    Button(action: { showCountryPicker = true }) {
                        HStack {
                            Text(selectedCountry.flag)
                            Text(CountryCodeData.localizedName(for: selectedCountry.code, isEnglish: LocaleHelper.isEnglish))
                            Spacer()
                            Text("+\(selectedCountry.dialCode)")
                                .foregroundColor(.secondary)
                        }
                    }
                }

                Section(header: Text("enter_number")) {
                    TextField("enter_number_hint", text: $numberText)
                        .keyboardType(.phonePad)
                }

                Section {
                    Button(action: openChat) {
                        HStack {
                            Spacer()
                            Text("open_chat")
                            Spacer()
                        }
                        .padding(.vertical, 8)
                    }
                    .disabled(numberText.trimmingCharacters(in: .whitespaces).isEmpty)
                }
            }
            .navigationTitle("app_name")
            .toolbar {
                ToolbarItem(placement: .navigationBarLeading) {
                    Menu {
                        NavigationLink(destination: HistoryView()) { Text("history") }
                        NavigationLink(destination: TemplatesView()) { Text("templates") }
                        NavigationLink(destination: SubscriptionView()) { Text("subscription_title") }
                    } label: { Image(systemName: "line.3.horizontal") }
                }
                ToolbarItem(placement: .navigationBarTrailing) {
                    NavigationLink(destination: SettingsView()) {
                        Image(systemName: "gearshape")
                    }
                }
            }
            .sheet(isPresented: $showCountryPicker) {
                CountryPickerView(selected: $selectedCountry)
            }
            .alert("app_name", isPresented: $showAlert) {
                Button("ok", role: .cancel) { }
            } message: {
                Text(alertMessage ?? "")
            }
        }
        .navigationViewStyle(StackNavigationViewStyle())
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
        let result = WhatsAppHelper.openWhatsApp(phoneNumber: formatted, message: selectedTemplate)
        switch result {
        case .success:
            saveToHistory(formatted, countryCode: selectedCountry.dialCode)
            numberText = ""
            selectedTemplate = nil
        case .invalidNumber:
            alertMessage = "error_invalid_number"
            showAlert = true
        case .limitReached:
            alertMessage = "subscription_title"
            showAlert = true
        case .error:
            alertMessage = "whatsapp_not_found"
            showAlert = true
        }
    }

    private func saveToHistory(_ fullNumber: String, countryCode: String) {
        PhoneNumberRepository.addOrUpdate(viewContext, number: fullNumber, countryCode: countryCode)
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

struct ContentView_Previews: PreviewProvider {
    static var previews: some View {
        ContentView()
            .environment(\.managedObjectContext, PersistenceController.shared.container.viewContext)
    }
}

//
//  TemplateCreateView.swift
//  DWhats
//
//  Create template: form + save. Uses MessageTemplateRepository.create.
//

import SwiftUI
import CoreData

struct TemplateCreateView: View {
    @Environment(\.managedObjectContext) private var viewContext
    @Environment(\.dismiss) private var dismiss
    @State private var name = ""
    @State private var message = ""

    var body: some View {
        NavigationView {
            TemplateFormView(
                name: $name,
                message: $message,
                saveButtonTitle: "save_template",
                onSave: saveTemplate,
                onCancel: { dismiss() }
            )
            .navigationTitle("add_template")
            .navigationBarTitleDisplayMode(.inline)
        }
    }

    private func saveTemplate() {
        let n = name.trimmingCharacters(in: .whitespaces)
        let m = message.trimmingCharacters(in: .whitespaces)
        guard !n.isEmpty, !m.isEmpty else { return }
        _ = MessageTemplateRepository.create(viewContext, name: n, message: m)
        dismiss()
    }
}

struct TemplateCreateView_Previews: PreviewProvider {
    static var previews: some View {
        TemplateCreateView()
            .environment(\.managedObjectContext, PersistenceController.shared.container.viewContext)
    }
}

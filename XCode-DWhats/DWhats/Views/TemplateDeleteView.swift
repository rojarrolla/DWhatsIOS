//
//  TemplateDeleteView.swift
//  DWhats
//
//  Delete template: confirmation alert/sheet and repository delete.
//

import SwiftUI
import CoreData

struct TemplateDeleteView: View {
    @Environment(\.managedObjectContext) private var viewContext
    @Environment(\.dismiss) private var dismiss
    let template: NSManagedObject
    var onDeleted: (() -> Void)?
    var onCancel: (() -> Void)?

    private var templateName: String {
        template.value(forKey: "name") as? String ?? ""
    }

    var body: some View {
        VStack(spacing: 24) {
            Text("delete_template_confirm")
                .multilineTextAlignment(.center)
                .padding()
            if !templateName.isEmpty {
                Text(templateName)
                    .font(.headline)
                    .foregroundColor(.secondary)
            }
            HStack(spacing: 16) {
                Button("cancel") {
                    onCancel?()
                    dismiss()
                }
                .buttonStyle(.bordered)
                Button("delete_template", role: .destructive) {
                    performDelete()
                }
                .buttonStyle(.borderedProminent)
            }
        }
        .padding()
        .navigationTitle("delete_template")
        .navigationBarTitleDisplayMode(.inline)
    }

    private func performDelete() {
        MessageTemplateRepository.delete(viewContext, template: template)
        onDeleted?()
        dismiss()
    }
}

private struct IdentifiableTemplate: Identifiable {
    let id: NSManagedObjectID
    let object: NSManagedObject
    init(object: NSManagedObject) {
        self.id = object.objectID
        self.object = object
    }
}

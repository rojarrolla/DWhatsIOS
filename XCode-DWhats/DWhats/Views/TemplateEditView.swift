//
//  TemplateEditView.swift
//  DWhats
//
//  Edit template: form pre-filled + save. Uses MessageTemplateRepository.update.
//

import SwiftUI
import CoreData

struct TemplateEditView: View {
    @Environment(\.managedObjectContext) private var viewContext
    @Environment(\.dismiss) private var dismiss
    let template: NSManagedObject
    var onDeleted: (() -> Void)?

    @State private var name: String = ""
    @State private var message: String = ""
    @State private var showDeleteConfirm = false

    private var canSave: Bool {
        !name.trimmingCharacters(in: .whitespaces).isEmpty &&
        !message.trimmingCharacters(in: .whitespaces).isEmpty
    }

    var body: some View {
        NavigationView {
            Form {
                Section(header: Text("template_name")) {
                    TextField("template_name_hint", text: $name)
                }
                Section(header: Text("template_message")) {
                    TextField("template_message_hint", text: $message)
                        .lineLimit(5)
                }
                Section {
                    Button(action: saveTemplate) {
                        HStack {
                            Spacer()
                            Text(LocalizedStringKey("save_template"))
                            Spacer()
                        }
                        .padding(.vertical, 8)
                    }
                    .disabled(!canSave)
                }
                Section {
                    Button("delete_template", role: .destructive) {
                        showDeleteConfirm = true
                    }
                }
            }
            .navigationTitle("edit_template")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .cancellationAction) {
                    Button("cancel", action: { dismiss() })
                }
            }
            .onAppear { loadTemplate() }
            .alert("delete_template", isPresented: $showDeleteConfirm) {
                Button("cancel", role: .cancel) { }
                Button("delete_template", role: .destructive) {
                    performDelete()
                }
            } message: {
                Text("delete_template_confirm")
            }
        }
    }

    private func loadTemplate() {
        name = template.value(forKey: "name") as? String ?? ""
        message = template.value(forKey: "message") as? String ?? ""
    }

    private func saveTemplate() {
        let n = name.trimmingCharacters(in: .whitespaces)
        let m = message.trimmingCharacters(in: .whitespaces)
        guard !n.isEmpty, !m.isEmpty else { return }
        MessageTemplateRepository.update(viewContext, template: template, name: n, message: m)
        dismiss()
    }

    private func performDelete() {
        MessageTemplateRepository.delete(viewContext, template: template)
        onDeleted?()
        dismiss()
    }
}

struct TemplateEditView_Previews: PreviewProvider {
    static var previews: some View {
        let ctx = PersistenceController.shared.container.viewContext
        let obj = NSEntityDescription.insertNewObject(forEntityName: "MessageTemplate", into: ctx)
        obj.setValue("Preview", forKey: "name")
        obj.setValue("Hello", forKey: "message")
        return TemplateEditView(template: obj)
            .environment(\.managedObjectContext, ctx)
    }
}

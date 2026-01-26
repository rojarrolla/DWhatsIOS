//
//  TemplatesView.swift
//  DWhats
//

import SwiftUI
import CoreData

struct TemplatesView: View {
    @Environment(\.managedObjectContext) private var viewContext
    @FetchRequest(fetchRequest: MessageTemplateRepository.fetchRequestAll())
    private var items: FetchedResults<NSManagedObject>
    @State private var showAddSheet = false

    var body: some View {
        List {
            if items.isEmpty {
                Text("no_templates")
                    .foregroundColor(.secondary)
            } else {
                ForEach(items, id: \.objectID) { obj in
                    templateRow(obj)
                }
            }
        }
        .navigationTitle("message_templates")
        .toolbar {
            ToolbarItem(placement: .primaryAction) {
                Button("add_template") { showAddSheet = true }
            }
        }
        .sheet(isPresented: $showAddSheet) {
            AddTemplateSheet { name, message in
                _ = MessageTemplateRepository.create(viewContext, name: name, message: message)
                showAddSheet = false
            }
        }
    }

    private func templateRow(_ obj: NSManagedObject) -> some View {
        let name = obj.value(forKey: "name") as? String ?? ""
        let message = obj.value(forKey: "message") as? String ?? ""
        return VStack(alignment: .leading, spacing: 4) {
            Text(name).font(.headline)
            if !message.isEmpty {
                Text(message)
                    .font(.caption)
                    .foregroundColor(.secondary)
                    .lineLimit(2)
            }
        }
        .padding(.vertical, 4)
    }
}

// MARK: - Añadir plantilla (mínimo para Fase 2; editar/borrar en Fase 3)

struct AddTemplateSheet: View {
    @Environment(\.dismiss) private var dismiss
    @State private var name = ""
    @State private var message = ""
    let onSave: (String, String) -> Void

    var body: some View {
        NavigationView {
            Form {
                Section(header: Text("template_name")) {
                    TextField("template_name_hint", text: $name)
                }
                Section(header: Text("template_message")) {
                    TextField("template_message_hint", text: $message)
                        .lineLimit(3)
                }
            }
            .navigationTitle("add_template")
            .toolbar {
                ToolbarItem(placement: .cancellationAction) {
                    Button("cancel") { dismiss() }
                }
                ToolbarItem(placement: .confirmationAction) {
                    Button("save") {
                        onSave(name, message)
                    }
                    .disabled(name.trimmingCharacters(in: .whitespaces).isEmpty || message.trimmingCharacters(in: .whitespaces).isEmpty)
                }
            }
        }
    }
}

struct TemplatesView_Previews: PreviewProvider {
    static var previews: some View {
        NavigationView {
            TemplatesView()
                .environment(\.managedObjectContext, PersistenceController.shared.container.viewContext)
        }
    }
}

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
    @State private var showCreateSheet = false
    @State private var templateToEdit: NSManagedObject?
    @State private var templateToDelete: NSManagedObject?

    var body: some View {
        List {
            if items.isEmpty {
                Text("no_templates")
                    .foregroundColor(.secondary)
            } else {
                ForEach(items, id: \.objectID) { obj in
                    templateRow(obj)
                        .contentShape(Rectangle())
                        .onTapGesture { templateToEdit = obj }
                        .contextMenu {
                            Button("edit_template") { templateToEdit = obj }
                            Button("delete_template", role: .destructive) { templateToDelete = obj }
                        }
                }
                .onDelete(perform: deleteAtOffsets)
            }
        }
        .navigationTitle("message_templates")
        .toolbar {
            ToolbarItem(placement: .primaryAction) {
                Button("add_template") { showCreateSheet = true }
            }
        }
        .sheet(isPresented: $showCreateSheet) {
            TemplateCreateView()
                .environment(\.managedObjectContext, viewContext)
        }
        .sheet(item: templateToEditBinding) { wrapper in
            TemplateEditView(template: wrapper.object, onDeleted: { templateToEdit = nil })
                .environment(\.managedObjectContext, viewContext)
        }
        .sheet(item: templateToDeleteBinding) { wrapper in
            NavigationView {
                TemplateDeleteView(
                    template: wrapper.object,
                    onDeleted: { templateToDelete = nil },
                    onCancel: { templateToDelete = nil }
                )
                .environment(\.managedObjectContext, viewContext)
                .toolbar {
                    ToolbarItem(placement: .cancellationAction) {
                        Button("cancel") { templateToDelete = nil }
                    }
                }
            }
        }
    }

    private var templateToEditBinding: Binding<TemplateWrapper?> {
        Binding(
            get: { templateToEdit.map { TemplateWrapper(object: $0) } },
            set: { templateToEdit = $0?.object }
        )
    }

    private var templateToDeleteBinding: Binding<TemplateWrapper?> {
        Binding(
            get: { templateToDelete.map { TemplateWrapper(object: $0) } },
            set: { templateToDelete = $0?.object }
        )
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

    private func deleteAtOffsets(_ offsets: IndexSet) {
        for index in offsets {
            let obj = items[index]
            MessageTemplateRepository.delete(viewContext, template: obj)
        }
    }
}

private struct TemplateWrapper: Identifiable {
    let id: NSManagedObjectID
    let object: NSManagedObject
    init(object: NSManagedObject) {
        self.id = object.objectID
        self.object = object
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

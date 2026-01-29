//
//  TemplateFormView.swift
//  DWhats
//
//  Shared form for template name and message; Save button. Used by Create and Edit.
//

import SwiftUI

struct TemplateFormView: View {
    @Binding var name: String
    @Binding var message: String
    var saveButtonTitle: String = "save_template"
    var onSave: () -> Void
    var onCancel: () -> Void

    private var canSave: Bool {
        !name.trimmingCharacters(in: .whitespaces).isEmpty &&
        !message.trimmingCharacters(in: .whitespaces).isEmpty
    }

    var body: some View {
        Form {
            Section(header: Text("template_name")) {
                TextField("template_name_hint", text: $name)
            }
            Section(header: Text("template_message")) {
                TextField("template_message_hint", text: $message)
                    .lineLimit(5)
            }
            Section {
                Button(action: onSave) {
                    HStack {
                        Spacer()
                        Text(LocalizedStringKey(saveButtonTitle))
                        Spacer()
                    }
                    .padding(.vertical, 8)
                }
                .disabled(!canSave)
            }
        }
        .toolbar {
            ToolbarItem(placement: .cancellationAction) {
                Button("cancel", action: onCancel)
            }
        }
    }
}

struct TemplateFormView_Previews: PreviewProvider {
    static var previews: some View {
        NavigationView {
            TemplateFormView(
                name: .constant(""),
                message: .constant(""),
                onSave: {},
                onCancel: {}
            )
        }
    }
}

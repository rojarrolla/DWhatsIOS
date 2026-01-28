//
//  HistoryView.swift
//  DWhats
//

import SwiftUI
import CoreData

struct HistoryView: View {
    @Environment(\.managedObjectContext) private var viewContext
    @FetchRequest(fetchRequest: PhoneNumberRepository.fetchRequestAll())
    private var items: FetchedResults<NSManagedObject>

    private var pinned: [NSManagedObject] {
        items.filter { ($0.value(forKey: "isPinned") as? Bool) == true }
    }

    private var recent: [NSManagedObject] {
        items.filter { ($0.value(forKey: "isPinned") as? Bool) != true }
    }

    var body: some View {
        List {
            Section(header: Text("pinned_numbers")) {
                if pinned.isEmpty {
                    Text("no_pinned_numbers").foregroundColor(.secondary)
                } else {
                    ForEach(pinned, id: \.objectID) { obj in
                        historyRow(obj)
                    }
                }
            }
            Section(header: Text("recent_numbers")) {
                if recent.isEmpty {
                    Text("no_recent_numbers").foregroundColor(.secondary)
                } else {
                    ForEach(recent, id: \.objectID) { obj in
                        historyRow(obj)
                    }
                }
            }
        }
        .navigationTitle("history")
    }

    private func historyRow(_ obj: NSManagedObject) -> some View {
        let number = obj.value(forKey: "number") as? String ?? ""
        return HStack {
            Text(formatDisplay(number))
            Spacer()
        }
        .contentShape(Rectangle())
        .onTapGesture {
            _ = WhatsAppHelper.openWhatsApp(phoneNumber: number, message: nil)
            PhoneNumberRepository.updateUsage(viewContext, phoneNumber: obj)
        }
    }

    private func formatDisplay(_ number: String) -> String {
        let clean = WhatsAppHelper.cleanPhoneNumber(number)
        if clean.count <= 10 { return clean }
        return "+" + clean
    }
}

struct HistoryView_Previews: PreviewProvider {
    static var previews: some View {
        NavigationView {
            HistoryView()
                .environment(\.managedObjectContext, PersistenceController.shared.container.viewContext)
        }
    }
}

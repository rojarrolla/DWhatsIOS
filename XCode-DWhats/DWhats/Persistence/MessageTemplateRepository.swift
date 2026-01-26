//
//  MessageTemplateRepository.swift
//  DWhats
//
//  Capa de datos para plantillas (MessageTemplate). Equivalente a MessageTemplateRepository.kt
//

import CoreData

enum MessageTemplateRepository {

    // MARK: - Fetch request (para @FetchRequest o uso manual)

    static func fetchRequestAll() -> NSFetchRequest<NSManagedObject> {
        let r = NSFetchRequest<NSManagedObject>(entityName: "MessageTemplate")
        r.sortDescriptors = [
            NSSortDescriptor(key: "useCount", ascending: false),
            NSSortDescriptor(key: "createdAt", ascending: false)
        ]
        return r
    }

    // MARK: - Consultas

    static func getByObjectID(_ context: NSManagedObjectContext, id: NSManagedObjectID) -> NSManagedObject? {
        try? context.existingObject(with: id)
    }

    static func getAll(_ context: NSManagedObjectContext) -> [NSManagedObject] {
        (try? context.fetch(fetchRequestAll())) ?? []
    }

    // MARK: - Escritura

    static func create(_ context: NSManagedObjectContext, name: String, message: String) -> NSManagedObject? {
        let n = name.trimmingCharacters(in: .whitespaces)
        let m = message.trimmingCharacters(in: .whitespaces)
        guard !n.isEmpty, !m.isEmpty else { return nil }

        let obj = NSEntityDescription.insertNewObject(forEntityName: "MessageTemplate", into: context)
        obj.setValue(n, forKey: "name")
        obj.setValue(m, forKey: "message")
        obj.setValue(Date(), forKey: "createdAt")
        obj.setValue(0, forKey: "useCount")
        try? context.save()
        return obj
    }

    static func update(_ context: NSManagedObjectContext, template: NSManagedObject, name: String, message: String) {
        template.setValue(name.trimmingCharacters(in: .whitespaces), forKey: "name")
        template.setValue(message.trimmingCharacters(in: .whitespaces), forKey: "message")
        try? context.save()
    }

    static func delete(_ context: NSManagedObjectContext, template: NSManagedObject) {
        context.delete(template)
        try? context.save()
    }

    static func deleteAll(_ context: NSManagedObjectContext) {
        let r = NSFetchRequest<NSFetchRequestResult>(entityName: "MessageTemplate")
        let del = NSBatchDeleteRequest(fetchRequest: r)
        try? context.execute(del)
        try? context.save()
    }

    static func incrementUseCount(_ context: NSManagedObjectContext, template: NSManagedObject) {
        if let n = template.value(forKey: "useCount") as? Int32 {
            template.setValue(n + 1, forKey: "useCount")
        } else {
            template.setValue(1, forKey: "useCount")
        }
        try? context.save()
    }
}

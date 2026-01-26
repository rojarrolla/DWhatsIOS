//
//  PhoneNumberRepository.swift
//  DWhats
//
//  Capa de datos para historial (PhoneNumber). Equivalente a PhoneNumberRepository.kt
//

import CoreData

enum PhoneNumberRepository {

    // MARK: - Fetch requests (para @FetchRequest o uso manual)

    static func fetchRequestAll() -> NSFetchRequest<NSManagedObject> {
        let r = NSFetchRequest<NSManagedObject>(entityName: "PhoneNumber")
        r.sortDescriptors = [
            NSSortDescriptor(key: "isPinned", ascending: false),
            NSSortDescriptor(key: "lastUsed", ascending: false)
        ]
        return r
    }

    static func fetchRequestPinned() -> NSFetchRequest<NSManagedObject> {
        let r = NSFetchRequest<NSManagedObject>(entityName: "PhoneNumber")
        r.predicate = NSPredicate(format: "isPinned == YES")
        r.sortDescriptors = [NSSortDescriptor(key: "lastUsed", ascending: false)]
        return r
    }

    static func fetchRequestRecent() -> NSFetchRequest<NSManagedObject> {
        let r = NSFetchRequest<NSManagedObject>(entityName: "PhoneNumber")
        r.predicate = NSPredicate(format: "isPinned == NO")
        r.sortDescriptors = [NSSortDescriptor(key: "lastUsed", ascending: false)]
        return r
    }

    // MARK: - Consultas

    static func getByNumber(_ context: NSManagedObjectContext, number: String) -> NSManagedObject? {
        let clean = WhatsAppHelper.cleanPhoneNumber(number)
        let r = NSFetchRequest<NSManagedObject>(entityName: "PhoneNumber")
        r.predicate = NSPredicate(format: "number == %@", clean)
        r.fetchLimit = 1
        return (try? context.fetch(r))?.first
    }

    // MARK: - Escritura

    /// Añade o actualiza: si existe, actualiza lastUsed y useCount; si no, inserta.
    static func addOrUpdate(_ context: NSManagedObjectContext, number: String, countryCode: String = "") {
        let clean = WhatsAppHelper.cleanPhoneNumber(number)
        let full = WhatsAppHelper.formatPhoneNumber(clean, countryDialCode: countryCode)
        guard WhatsAppHelper.isValidPhoneNumber(full) else { return }

        if let existing = getByNumber(context, number: full) {
            existing.setValue(Date(), forKey: "lastUsed")
            if let n = existing.value(forKey: "useCount") as? Int32 {
                existing.setValue(n + 1, forKey: "useCount")
            } else {
                existing.setValue(1, forKey: "useCount")
            }
        } else {
            let obj = NSEntityDescription.insertNewObject(forEntityName: "PhoneNumber", into: context)
            obj.setValue(full, forKey: "number")
            obj.setValue(countryCode, forKey: "countryCode")
            obj.setValue(false, forKey: "isPinned")
            obj.setValue(Date(), forKey: "lastUsed")
            obj.setValue(1, forKey: "useCount")
        }
        try? context.save()
    }

    static func delete(_ context: NSManagedObjectContext, phoneNumber: NSManagedObject) {
        context.delete(phoneNumber)
        try? context.save()
    }

    static func deleteAll(_ context: NSManagedObjectContext) {
        let r = NSFetchRequest<NSFetchRequestResult>(entityName: "PhoneNumber")
        let del = NSBatchDeleteRequest(fetchRequest: r)
        try? context.execute(del)
        try? context.save()
    }

    static func updatePinned(_ context: NSManagedObjectContext, phoneNumber: NSManagedObject, isPinned: Bool) {
        phoneNumber.setValue(isPinned, forKey: "isPinned")
        try? context.save()
    }

    static func updateUsage(_ context: NSManagedObjectContext, phoneNumber: NSManagedObject) {
        phoneNumber.setValue(Date(), forKey: "lastUsed")
        if let n = phoneNumber.value(forKey: "useCount") as? Int32 {
            phoneNumber.setValue(n + 1, forKey: "useCount")
        } else {
            phoneNumber.setValue(1, forKey: "useCount")
        }
        try? context.save()
    }
}

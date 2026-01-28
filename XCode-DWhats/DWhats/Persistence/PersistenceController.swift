//
//  PersistenceController.swift
//  DWhats
//
//  Core Data stack. Modelo: DWhatsModel.xcdatamodeld (PhoneNumber, MessageTemplate)
//

import CoreData

struct PersistenceController {
    static let shared = PersistenceController()

    let container: NSPersistentContainer

    init(inMemory: Bool = false) {
        func load(_ container: NSPersistentContainer) -> Error? {
            let sema = DispatchSemaphore(value: 0)
            var loadError: Error?
            container.loadPersistentStores { _, error in
                loadError = error
                sema.signal()
            }
            sema.wait()
            return loadError
        }

        let primary = NSPersistentContainer(name: "DWhatsModel")
        if inMemory {
            primary.persistentStoreDescriptions.first?.url = URL(fileURLWithPath: "/dev/null")
        }

        if let error = load(primary) {
            // Evitar crash en producción: log + fallback a store en memoria.
            print("Core Data: fallo al cargar persistent store: \(error)")

            let fallback = NSPersistentContainer(name: "DWhatsModel")
            fallback.persistentStoreDescriptions.first?.url = URL(fileURLWithPath: "/dev/null")
            if let fallbackError = load(fallback) {
                // Si incluso el fallback falla, lo registramos; la app seguirá, pero la persistencia no funcionará.
                print("Core Data: fallo también al cargar fallback en memoria: \(fallbackError)")
            }
            container = fallback
        } else {
            container = primary
        }

        container.viewContext.automaticallyMergesChangesFromParent = true
        container.viewContext.mergePolicy = NSMergeByPropertyObjectTrumpMergePolicy
    }
}

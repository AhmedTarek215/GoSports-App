//
//  CoreDataTestHelper.swift
//  GoSports
//
//  Created by Youssef Abd El-Fatah on 05/06/2026.
//


// CoreDataTestHelper.swift
import CoreData
@testable import GoSports

class CoreDataTestHelper {
    
    // Create an in-memory Core Data stack for testing
    static func createInMemoryContext() -> NSManagedObjectContext {
        // Create a managed object model
        guard let modelURL = Bundle.main.url(forResource: "GoSports", withExtension: "momd"),
              let model = NSManagedObjectModel(contentsOf: modelURL) else {
            fatalError("Failed to load data model")
        }
        
        // Create persistent store coordinator with in-memory store
        let coordinator = NSPersistentStoreCoordinator(managedObjectModel: model)
        do {
            try coordinator.addPersistentStore(ofType: NSInMemoryStoreType, configurationName: nil, at: nil, options: nil)
        } catch {
            fatalError("Failed to create in-memory store: \(error)")
        }
        
        // Create and return context
        let context = NSManagedObjectContext(.mainQueue)
        context.persistentStoreCoordinator = coordinator
        return context
    }
    
    // Alternative: Use existing persistent container
    static func createInMemoryContainer() -> NSPersistentContainer {
        let container = NSPersistentContainer(name: "YourDataModelName")
        container.persistentStoreDescriptions.first?.url = URL(fileURLWithPath: "/dev/null")
        container.loadPersistentStores { _, error in
            if let error = error {
                fatalError("Failed to load in-memory store: \(error)")
            }
        }
        return container
    }
}

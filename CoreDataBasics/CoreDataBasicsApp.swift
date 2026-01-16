//
//  CoreDataBasicsApp.swift
//  CoreDataBasics
//
//  Created by Aravind on 15/01/26.
//

import SwiftUI
import CoreData

@main
struct CoreDataBasicsApp: App {
    let persistenceController = PersistenceController.shared

    var body: some Scene {
        WindowGroup {
            ContentView()
                .environment(\.managedObjectContext, persistenceController.container.viewContext)
        }
    }
}

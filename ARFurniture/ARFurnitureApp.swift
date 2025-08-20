//
//  ARFurnitureApp.swift
//  ARFurniture
//
//  Created by Stanley Egbe on 20/08/2025.
//

import SwiftUI

@main
struct ARFurnitureApp: App {
    let persistenceController = PersistenceController.shared

    var body: some Scene {
        WindowGroup {
            ContentView()
                .environment(\.managedObjectContext, persistenceController.container.viewContext)
        }
    }
}

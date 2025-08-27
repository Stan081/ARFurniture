//
//  ARFurnitureApp.swift
//  ARFurniture
//
//  Created by Stanley Egbe on 20/08/2025.
//

import SwiftUI

@main
struct ARFurnitureApp: App {
    // 1️⃣ Create a single shared instance here
    @StateObject private var modelStore = ModelStore()

    var body: some Scene {
        WindowGroup {
            // 2️⃣ Inject it once at the top level
            MainTabView()
                .environmentObject(modelStore)
        }
    }
}

struct MainTabView: View {
    var body: some View {
        TabView {
            ModelLibraryView()
                .tabItem {
                    Label("Generate", systemImage: "cube.transparent")
                }

            PlaceTabView()
                .tabItem {
                    Label("Place", systemImage: "arkit")
                }
        }
    }
}


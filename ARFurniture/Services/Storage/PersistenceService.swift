//
//  PersistenceService.swift
//  ARFurniture
//
//  Created by Stanley Egbe on 22/08/2025.
//

import Foundation

enum PersistenceService {
    private static var fileURL: URL {
        FileManager.default.urls(for: .documentDirectory, in: .userDomainMask)[0]
            .appendingPathComponent("models.json")
    }

    static func save(_ models: [ModelItem]) {
        do {
            let data = try JSONEncoder().encode(models)
            try data.write(to: fileURL)
        } catch {
            print("Save error:", error)
        }
    }

    static func load() -> [ModelItem] {
        do {
            let data = try Data(contentsOf: fileURL)
            return try JSONDecoder().decode([ModelItem].self, from: data)
        } catch {
            return []
        }
    }
}

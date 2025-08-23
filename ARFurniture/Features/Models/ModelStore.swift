//
//  ModelStore.swift
//  ARFurniture
//
//  Created by Stanley Egbe on 22/08/2025.
//
import SwiftUI
import RealityKit
import UIKit

class ModelStore: ObservableObject {
    @Published var models: [ModelItem] = [] {
        didSet { PersistenceService.save(models) }
    }

    init() {
        models = PersistenceService.load()
    }

    func addModel(name: String, thumbnail: UIImage?, usdzData: Data? = nil) {
        let newModel = ModelItem(
            id: UUID(),
            name: name,
            thumbnailData: thumbnail?.jpegData(compressionQuality: 0.8),
            fileName: saveUSDZFile(name: name, data: usdzData)
        )
        models.append(newModel)
    }

    func deleteModel(at offsets: IndexSet) {
        for index in offsets {
            if let fileName = models[index].fileName {
                deleteUSDZFile(named: fileName)
            }
        }
        models.remove(atOffsets: offsets)
    }

    private func saveUSDZFile(name: String, data: Data?) -> String? {
        guard let data else { return nil }
        let safeName = name.replacingOccurrences(of: " ", with: "_") + ".usdz"
        let url = FileManager.default.urls(for: .documentDirectory, in: .userDomainMask)[0]
            .appendingPathComponent(safeName)
        do {
            try data.write(to: url)
            return safeName
        } catch {
            print("USDZ save error:", error)
            return nil
        }
    }

    private func deleteUSDZFile(named fileName: String) {
        let url = FileManager.default.urls(for: .documentDirectory, in: .userDomainMask)[0]
            .appendingPathComponent(fileName)
        try? FileManager.default.removeItem(at: url)
    }
}

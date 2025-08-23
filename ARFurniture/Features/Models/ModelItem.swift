//
//  ModelItem.swift
//  ARFurniture
//
//  Created by Stanley Egbe on 22/08/2025.
//

import SwiftUI
import RealityKit
import UIKit

//struct ModelItem: Identifiable {
//    let id = UUID()
//    let name: String        // display + filename (no extension)
////    let thumbnail: Image    // static SwiftUI thumbnail
//    let fileName: String    // e.g. "chair.usdz"
//
//    init(name: String, fileName: String) {
//        self.name = name
//        self.fileName = fileName
////        self.thumbnail = Image(name.lowercased()) // expects PNG in Assets.xcassets
//    }
//
//    func loadEntity() async throws -> Entity {
//        let entity = try await Entity.init(named: fileName)
//        await entity.generateCollisionShapes(recursive: true)
//        return entity
//    }
//}

// Model representation
struct ModelItem: Identifiable, Codable {
    let id: UUID
    var name: String
    var thumbnailData: Data?
    var fileName: String? // Stored USDZ filename

    var thumbnail: UIImage? {
        thumbnailData.flatMap { UIImage(data: $0) }
    }
}


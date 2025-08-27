//
//  PlacementModel.swift
//  ARFurniture
//
//  Created by Stanley Egbe on 22/08/2025.
//

import UIKit
import RealityKit

protocol PlaceableModel {
    func makeEntity() throws -> ModelEntity
}

// Simple default you can replace with a USDZ-backed model next milestone.
struct BoxModel: PlaceableModel {
    var size: Float = 0.4
    var color: UIColor = .systemTeal

    func makeEntity() throws -> ModelEntity {
        let mesh = MeshResource.generateBox(size: size, cornerRadius: 0.02)
        var material = SimpleMaterial(color: color, isMetallic: true)
        material.metallic = 0.6
        material.roughness = 0.2

        let model = ModelEntity(mesh: mesh, materials: [material])
        model.generateCollisionShapes(recursive: true)
        return model
    }
}

struct LibraryModel: PlaceableModel {
    let item: ModelItem
    func makeEntity() throws -> ModelEntity {
        // Default sync fallback (placeholder cube) until async load is wired in.
        let placeholder = MeshResource.generateBox(size: 0.2)
        let mat = SimpleMaterial(color: .gray, isMetallic: false)
        return ModelEntity(mesh: placeholder, materials: [mat])
    }
}


struct AnyPlaceableEntity: PlaceableModel {
    let entity: ModelEntity
    init(_ entity: ModelEntity) { self.entity = entity }

    func makeEntity() throws -> ModelEntity {
        entity.clone(recursive: true)
    }
}

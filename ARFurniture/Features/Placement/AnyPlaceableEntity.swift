//
//  AnyPlaceableEntity.swift
//  ARFurniture
//
//  Created by Stanley Egbe on 23/08/2025.
//

import UIKit
import RealityKit

struct AnyPlaceableEntity: PlaceableModel {
    let entity: Entity
    init(_ entity: Entity) { self.entity = entity }

    func makeEntity() throws -> Entity {
        entity.clone(recursive: true)
    }
}

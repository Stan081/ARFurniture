//
//  FocusIndicator.swift
//  ARFurniture
//
//  Created by Stanley Egbe on 22/08/2025.
//

import UIKit
import RealityKit

final class FocusIndicator: Entity, HasModel {
    private var validMaterial: SimpleMaterial
    private var invalidMaterial: SimpleMaterial

    required init() {
        // Square plane that orients with the hit surface.
        let mesh = MeshResource.generatePlane(width: 0.12, depth: 0.12)

        var good = SimpleMaterial(color: .systemGreen.withAlphaComponent(0.85), isMetallic: false)
        good.roughness = 0.4

        var bad = SimpleMaterial(color: .systemRed.withAlphaComponent(0.85), isMetallic: false)
        bad.roughness = 0.4

        self.validMaterial = good
        self.invalidMaterial = bad

        super.init()

        self.model = ModelComponent(mesh: mesh, materials: [bad])
        // Start hidden until we have a hit.
        self.isEnabled = false
        // Slightly lift to mitigate z-fighting on horizontal planes.
        self.position.y = 0.001
        // Subtle initial scale; we’ll tween to full when we get a lock.
        self.scale = .init(repeating: 0.8)
    }

    required init(from decoder: Decoder) throws {
        fatalError("init(from:) has not been implemented")
    }

    func update(valid: Bool) {
        self.model?.materials = [valid ? validMaterial : invalidMaterial]
        self.isEnabled = true
        // Gentle pulse when valid to draw attention.
        let target: SIMD3<Float> = valid ? .one : .init(repeating: 0.9)
        self.move(to: Transform(scale: target,
                                rotation: simd_quatf(angle: 0, axis: [0, 1, 0]),
                                translation: self.position),
                  relativeTo: self.parent,
                  duration: 0.12,
                  timingFunction: .easeInOut)
    }

    func hide() {
        self.isEnabled = false
    }
}

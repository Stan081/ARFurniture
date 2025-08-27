//
//  PlacementController.swift
//  ARFurniture
//
//  Created by Stanley Egbe on 22/08/2025.
//

import Foundation
import RealityKit
import ARKit
import UIKit
import Combine

final class PlacementController {
    private weak var arView: ARView?
    private let focusAnchor = AnchorEntity(world: .init(diagonal: SIMD4<Float>(repeating: 1)))
    private let focus = FocusIndicator()
    private var updateCancellable: Cancellable?
    private var lastValidTransform: simd_float4x4?

    // Swap this for a library-driven model next milestone.
    var currentModel: PlaceableModel?
    
    let toastSubject = PassthroughSubject<String, Never>()

    init(arView: ARView) {
        self.arView = arView
        arView.scene.addAnchor(focusAnchor)
        focusAnchor.addChild(focus)

        // Center-screen update loop.
        updateCancellable = arView.scene.subscribe(to: SceneEvents.Update.self) { [weak self] _ in
            self?.updateFocus()
        }
    }

    deinit {
        updateCancellable?.cancel()
    }


    func handleTap(at screenPoint: CGPoint) {
        guard let arView = arView else { return }

        // Check if a model is selected before proceeding
        guard currentModel != nil else {
            // Publish the toast message
            toastSubject.send("Please select a model first.")
            return
        }

        // Prefer the most stable, surface-backed result under the finger.
        let result = arView.raycast(from: screenPoint, allowing: .existingPlaneGeometry, alignment: .any).first
            ?? arView.raycast(from: screenPoint, allowing: .estimatedPlane, alignment: .any).first

        let transform = result?.worldTransform ?? lastValidTransform
        guard let world = transform else { return }

        place(at: world)
        impact(.medium)
    }
 
//        func place(at worldTransform: simd_float4x4) {
//            guard let arView = arView else { return }
//    
//            let anchor = AnchorEntity(world: worldTransform)
//            do {
//                let entity = try currentModel?.makeEntity()
//                let modelClone = entity!.clone(recursive: true)
//    
//                modelClone.generateCollisionShapes(recursive: true)
//    
//                // Add the interactive model to the anchor
//                anchor.addChild(modelClone)
//    
//                // Add the anchor to your scene
//                arView.scene.addAnchor(anchor)
//    
//            } catch {
//                print("Placement error: \(error)")
//            }
//        }
    
    func place(at worldTransform: simd_float4x4) {
        guard let arView = arView else { return }

        let anchor = AnchorEntity(world: worldTransform)
        do {
            guard let entity = try currentModel?.makeEntity() else { return }
            let modelClone = entity.clone(recursive: true)

            // Required for gestures
            modelClone.generateCollisionShapes(recursive: true)

            // Add gestures
            if let interactableModel = modelClone as? Entity & HasCollision {
                arView.installGestures([.rotation, .scale, .translation], for: interactableModel)
            }

            // Add the interactive model to the anchor
            anchor.addChild(modelClone)

            // Add the anchor to your scene
            arView.scene.addAnchor(anchor)

        } catch {
            print("Placement error: \(error)")
        }
    }

    
    private func updateFocus() {
        guard let arView = arView,
              let frame = arView.session.currentFrame else { return }

        // Raycast from the view’s center.
        let viewSize = arView.bounds.size
        let center = CGPoint(x: viewSize.width / 2, y: viewSize.height / 2)

        let result = arView.raycast(from: center, allowing: .existingPlaneGeometry, alignment: .any).first
            ?? arView.raycast(from: center, allowing: .estimatedPlane, alignment: .any).first

        if let hit = result {
            lastValidTransform = hit.worldTransform

            // Apply pose from the hit (respects vertical/horizontal orientation).
            focusAnchor.transform = Transform(matrix: hit.worldTransform)

            // Consider lighting availability; we don’t use it yet but it’s here if needed.
            _ = frame.lightEstimate

            focus.update(valid: true)
        } else {
            focus.hide()
        }
    }

    private func impact(_ style: UIImpactFeedbackGenerator.FeedbackStyle) {
        let generator = UIImpactFeedbackGenerator(style: style)
        generator.impactOccurred()
    }
    
    
    
}


//    func place(at worldTransform: simd_float4x4) {
//        guard let arView = arView else { return }
//
//        let anchor = AnchorEntity(world: worldTransform)
//        do {
//            let entity = try currentModel?.makeEntity()
//            let modelClone = entity!.clone(recursive: true)
//
//            modelClone.generateCollisionShapes(recursive: true)
//            arView.installGestures([.translation, .rotation, .scale], for: modelClone as! HasCollision)
//
//            // Add the interactive model to the anchor
//            anchor.addChild(modelClone)
//
//            // Add the anchor to your scene
//            arView.scene.addAnchor(anchor)
//
//            // Pop-in animation.
////            entity.scale = .init(repeating: 0.001)
////            arView.scene.addAnchor(anchor)
////            entity.move(to: Transform(scale: .one,
////                                      rotation: simd_quatf(angle: 0, axis: [0, 1, 0]),
////                                      translation: entity.position),
////                        relativeTo: entity.parent,
////                        duration: 0.18,
////                        timingFunction: .easeOut)
//        } catch {
//            print("Placement error: \(error)")
//        }
//    }
//


//    func handleTap(at screenPoint: CGPoint) {
//        guard let arView = arView else { return }
//
//        // Prefer the most stable, surface-backed result under the finger.
//        let result = arView.raycast(from: screenPoint, allowing: .existingPlaneGeometry, alignment: .any).first
//            ?? arView.raycast(from: screenPoint, allowing: .estimatedPlane, alignment: .any).first
//
//        let transform = result?.worldTransform ?? lastValidTransform
//        guard let world = transform else { return }
//
//        place(at: world)
//        impact(.medium)
//    }

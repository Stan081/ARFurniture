//
//  FocusController.swift
//  ARFurniture
//
//  Created by Stanley Egbe on 23/08/2025.
//


import RealityKit
import ARKit
import Combine

final class FocusController {
    private weak var arView: ARView?
    private let focusAnchor = AnchorEntity(world: .zero)
    private let focus = FocusIndicator()
    private var updateCancellable: Cancellable?
    private var lastValidTransform: simd_float4x4?

    init(arView: ARView) {
        self.arView = arView
        arView.scene.addAnchor(focusAnchor)
        focusAnchor.addChild(focus)

        // Subscribe to scene updates
        updateCancellable = arView.scene.subscribe(to: SceneEvents.Update.self) { [weak self] _ in
            self?.updateFocus()
        }
    }

    deinit {
        updateCancellable?.cancel()
    }

    @MainActor func handleTap(at screenPoint: CGPoint, placementController: PlacementController) {
        guard let arView = arView else { return }

        let result = arView.raycast(from: screenPoint, allowing: .existingPlaneGeometry, alignment: .any).first
            ?? arView.raycast(from: screenPoint, allowing: .estimatedPlane, alignment: .any).first

        let transform = result?.worldTransform ?? lastValidTransform
        guard let world = transform else { return }

        placementController.place(at: world)
    }

    private func updateFocus() {
        guard let arView = arView,
              let _ = arView.session.currentFrame else { return }

        let viewSize = arView.bounds.size
        let center = CGPoint(x: viewSize.width / 2, y: viewSize.height / 2)

        let result = arView.raycast(from: center, allowing: .existingPlaneGeometry, alignment: .any).first
            ?? arView.raycast(from: center, allowing: .estimatedPlane, alignment: .any).first

        if let hit = result {
            lastValidTransform = hit.worldTransform
            focusAnchor.transform = Transform(matrix: hit.worldTransform)
            focus.update(valid: true)
        } else {
            focus.hide()
        }
    }
}

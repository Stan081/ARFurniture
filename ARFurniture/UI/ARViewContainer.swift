//
//  ARViewContainer.swift
//  ARFurniture
//
//  Created by Stanley Egbe on 22/08/2025.
//

import SwiftUI
import RealityKit
import ARKit

struct ARViewContainer: UIViewRepresentable {
    @Binding var controllerRef: PlacementController?
    func makeCoordinator() -> Coordinator { Coordinator() }

    func makeUIView(context: Context) -> ARView {
        let arView = ARView(frame: .zero, cameraMode: .ar, automaticallyConfigureSession: false)

        // Coaching overlay remains for user guidance.
        let coaching = ARCoachingOverlayView()
        coaching.session = arView.session
        coaching.autoresizingMask = [.flexibleWidth, .flexibleHeight]
        coaching.goal = .anyPlane
        arView.addSubview(coaching)

        // Configure AR session.
        let config = ARWorldTrackingConfiguration()
        config.planeDetection = [.horizontal, .vertical]
        if ARWorldTrackingConfiguration.supportsSceneReconstruction(.mesh) {
            config.sceneReconstruction = .mesh
        }
        if ARWorldTrackingConfiguration.supportsFrameSemantics(.personSegmentationWithDepth) {
            config.frameSemantics.insert(.personSegmentationWithDepth)
        }
        arView.session.run(config, options: [.resetTracking, .removeExistingAnchors])

        // Placement controller
        let controller = PlacementController(arView: arView)
        context.coordinator.controller = controller
        controllerRef = controller

        // Tap gesture -> delegate to controller.
        let tap = UITapGestureRecognizer(target: context.coordinator, action: #selector(Coordinator.handleTap(_:)))
        arView.addGestureRecognizer(tap)
        context.coordinator.arView = arView

        return arView
    }

    func updateUIView(_ uiView: ARView, context: Context) { }

    class Coordinator: NSObject {
        weak var arView: ARView?
        var controller: PlacementController?

        @objc
        func handleTap(_ sender: UITapGestureRecognizer) {
            guard let arView = arView else { return }
            let pt = sender.location(in: arView)
            controller?.handleTap(at: pt)
        }
    }
}


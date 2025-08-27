//
//  ThumbnailGenerator.swift
//  ARFurniture
//
//  Created by Stanley Egbe on 25/08/2025.
//


import RealityKit
import UIKit
import Combine

class ThumbnailGenerator {
    static func generateThumbnail(for url: URL, size: CGSize = CGSize(width: 200, height: 200), completion: @escaping (UIImage?) -> Void) {
        let arView = ARView(frame: CGRect(origin: .zero, size: size))
        arView.scene.anchors.removeAll()

        let camera = PerspectiveCamera()
        let cameraAnchor = AnchorEntity(world: [0, 0.1, 0.2]) // Position camera slightly away
        cameraAnchor.addChild(camera)
        arView.scene.addAnchor(cameraAnchor)

        // Load the model
        let request = Entity.loadModelAsync(contentsOf: url)
        
        // Use Combine to handle the async loading
        var cancellable: AnyCancellable?
        cancellable = request.sink(receiveCompletion: { error in
            print("Error loading model for thumbnail: \(error)")
            completion(nil)
            cancellable?.cancel()
        }, receiveValue: { entity in
            // Position and frame the model
            let modelAnchor = AnchorEntity(world: .zero)
            modelAnchor.addChild(entity)
            arView.scene.addAnchor(modelAnchor)
            
            // Take a snapshot
            arView.snapshot(saveToHDR: false) { image in
                completion(image)
                cancellable?.cancel()
            }
        })
    }
}

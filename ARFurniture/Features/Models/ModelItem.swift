//
//  ModelItem.swift
//  ARFurniture
//
//  Created by Stanley Egbe on 22/08/2025.
//

import SwiftUI
import RealityKit
import UIKit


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


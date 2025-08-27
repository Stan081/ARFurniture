import Foundation
import RealityKit
import Combine

enum PlacementModelLoader {

    static func loadPlaceableModel(named fileName: String) async throws -> PlaceableModel {
        let url = FileManager.default.urls(for: .documentDirectory, in: .userDomainMask)[0]
            .appendingPathComponent(fileName)

        if #available(iOS 17.0, *) {
            // Swift 6-safe async initializer
            let entity = try await ModelEntity(contentsOf: url)
            return AnyPlaceableEntity(entity)
        } else {
            // Fallback for older OS versions using Combine
            return try await loadViaCombine(url: url)
        }
    }

    private static func loadViaCombine(url: URL) async throws -> PlaceableModel {
        try await withCheckedThrowingContinuation { continuation in
            var cancellable: AnyCancellable?
            cancellable = ModelEntity.loadAsync(contentsOf: url)
                .sink(
                    receiveCompletion: { completion in
                        if case let .failure(error) = completion {
                            continuation.resume(throwing: error)
                        }
                        cancellable?.cancel()
                        cancellable = nil
                    },
                    receiveValue: { entity in
                        continuation.resume(returning: AnyPlaceableEntity(entity as! ModelEntity))
                        cancellable?.cancel()
                        cancellable = nil
                    }
                )
        }
    }
}

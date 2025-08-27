//
//  PlaceTabView.swift
//  ARFurniture
//
//  Created by Stanley Egbe on 22/08/2025.
//
import SwiftUI
import RealityKit


//struct PlaceTabView: View {
//    @EnvironmentObject var modelStore: ModelStore
//    @State private var controllerRef: PlacementController?
//
//    var body: some View {
//        NavigationView {
//            if modelStore.models.isEmpty {
//                EmptyLibraryView()
//            } else {
//                ZStack(alignment: .bottom) {
//                    ARViewContainer(controllerRef: $controllerRef)
//                        .ignoresSafeArea()
//
//                    ScrollView(.horizontal, showsIndicators: false) {
//                        HStack(spacing: 16) {
//                            ForEach(modelStore.models) { model in
//                                Button {
//                                    if let fileName = model.fileName {
//                                        loadModel(named: fileName)
//                                    }
//                                } label: {
//                                    VStack {
//                                        if let thumb = model.thumbnail {
//                                            Image(uiImage: thumb)
//                                                .resizable()
//                                                .frame(width: 64, height: 64)
//                                                .cornerRadius(8)
//                                        } else {
//                                            Color.gray.frame(width: 64, height: 64)
//                                                .cornerRadius(8)
//                                        }
//                                        Text(model.name).font(.caption)
//                                    }
//                                }
//                            }
//                        }
//                        .padding()
//                        .background(.ultraThinMaterial)
//                    }
//                }
//                .navigationTitle("Place")
//            }
//        }
//    }
//
//    private func loadModel(named fileName: String) {
//        let url = FileManager.default.urls(for: .documentDirectory, in: .userDomainMask)[0]
//            .appendingPathComponent(fileName)
//
//        Task {
//            do {
//                // Await the actual Entity from the LoadRequest
//                let entity = try await Entity.load(contentsOf: url)
//                let placeable = AnyPlaceableEntity(entity)
//                controllerRef?.currentModel = placeable
//            } catch {
//                print("Error loading model:", error)
//            }
//        }
//    }
//
//}

struct PlaceTabView: View {
    @EnvironmentObject var modelStore: ModelStore
    @State private var controllerRef: PlacementController?
    @State private var selectedModel: ModelItem?

    var body: some View {
        NavigationView {
            if modelStore.models.isEmpty {
                EmptyLibraryView()
            } else {
                ZStack(alignment: .bottom) {
                    ARViewContainer(controllerRef: $controllerRef)
                        .ignoresSafeArea()

                    ScrollView(.horizontal, showsIndicators: false) {
                        HStack(spacing: 16) {
                            ForEach(modelStore.models) { model in
                                Button {
                                    if let fileName = model.fileName {
                                        loadModel(named: fileName, model: model)
                                    }
                                } label: {
                                    VStack {
                                        if let thumb = model.thumbnail {
                                            Image(uiImage: thumb)
                                                .resizable()
                                                .frame(width: 64, height: 64)
                                                .cornerRadius(8)
                                                .overlay(
                                                    RoundedRectangle(cornerRadius: 8)
                                                        .stroke(model.id == selectedModel?.id ? Color.blue : Color.clear, lineWidth: 3)
                                                )
                                        } else {
                                            Color.gray
                                                .frame(width: 64, height: 64)
                                                .cornerRadius(8)
                                                .overlay(
                                                    RoundedRectangle(cornerRadius: 8)
                                                        .stroke(model.id == selectedModel?.id ? Color.blue : Color.clear, lineWidth: 3)
                                                )
                                        }
                                        Text(model.name).font(.caption)
                                    }
                                }
                            }
                        }
                        .padding()
                        .background(.ultraThinMaterial)
                    }
                }
                .navigationTitle("Place")
            }
        }
    }

    private func loadModel(named fileName: String, model: ModelItem) {
        let url = FileManager.default.urls(for: .documentDirectory, in: .userDomainMask)[0]
            .appendingPathComponent(fileName)

        Task {
            do {
                let entity = try await ModelEntity.init(contentsOf: url)
                let placeable = AnyPlaceableEntity(entity)
                controllerRef?.currentModel = placeable
                selectedModel = model // Update the selected model state
            } catch {
                print("Error loading model:", error)
            }
        }
    }
}

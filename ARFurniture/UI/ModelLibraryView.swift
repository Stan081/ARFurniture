//
//  ModelLibraryView.swift
//  ARFurniture
//
//  Created by Stanley Egbe on 25/08/2025.
//


import SwiftUI
import UniformTypeIdentifiers

struct ModelLibraryView: View {
    @EnvironmentObject var modelStore: ModelStore
    @State private var isShowingImporter = false
    @State private var controllerRef: PlacementController?

    var body: some View {
        NavigationView {
            List {
                ForEach(modelStore.models) { model in
                    NavigationLink(destination: ARViewContainer(controllerRef: $controllerRef)) {
                        HStack {
                            if let thumbnail = model.thumbnail {
                                Image(uiImage: thumbnail)
                                    .resizable()
                                    .frame(width: 80, height: 80)
                                    .cornerRadius(8)
                            } else {
                                Image(systemName: "cube.box")
                                    .font(.largeTitle)
                                    .frame(width: 80, height: 80)
                            }
                            Text(model.name)
                                .font(.headline)
                        }
                    }
                }
                .onDelete(perform: modelStore.deleteModel)
            }
            .navigationTitle("My Models")
            .toolbar {
                ToolbarItem(placement: .navigationBarTrailing) {
                    Button {
                        isShowingImporter = true
                    } label: {
                        Image(systemName: "plus")
                    }
                }
            }
            .fileImporter(isPresented: $isShowingImporter, allowedContentTypes: [.usdz]) { result in
                handleImport(result: result)
            }
        }
    }

    private func handleImport(result: Result<URL, Error>) {
        switch result {
        case .success(let url):
            guard url.startAccessingSecurityScopedResource() else { return }
            defer { url.stopAccessingSecurityScopedResource() }

            do {
                let usdzData = try Data(contentsOf: url)
                let modelName = url.deletingPathExtension().lastPathComponent
                
                // Generate thumbnail asynchronously
                ThumbnailGenerator.generateThumbnail(for: url) { image in
                    // Add to the store on the main thread
                    DispatchQueue.main.async {
                        modelStore.addModel(name: modelName, thumbnail: image, usdzData: usdzData)
                    }
                }
            } catch {
                print("Error reading file data: \(error.localizedDescription)")
            }

        case .failure(let error):
            print("Error importing file: \(error.localizedDescription)")
        }
    }
}

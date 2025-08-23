//
//  GenerateTabView.swift
//  ARFurniture
//
//  Created by Stanley Egbe on 22/08/2025.
//
import SwiftUI

struct GenerateTabView: View {
    @EnvironmentObject var modelStore: ModelStore
    @State private var isGenerating = false
    
    var body: some View {
        NavigationView {
            VStack(spacing: 20) {
                Button {
                    isGenerating = true
                    DispatchQueue.main.asyncAfter(deadline: .now() + 1.2) {
                        let placeholderThumb = UIImage(systemName: "cube.fill")?
                            .withTintColor(.systemBlue, renderingMode: .alwaysOriginal)
                        modelStore.addModel(
                            name: "Model \(modelStore.models.count + 1)",
                            thumbnail: placeholderThumb
                        )
                        isGenerating = false
                    }
                } label: {
                    Text("Capture & Generate Model")
                        .font(.headline)
                        .padding()
                        .frame(maxWidth: .infinity)
                        .background(Color.blue)
                        .foregroundColor(.white)
                        .cornerRadius(12)
                }
                
                if isGenerating {
                    ProgressView("Generating Model…")
                }
                
                if modelStore.models.isEmpty {
                    VStack(spacing: 12) {
                        Image(systemName: "cube.transparent")
                            .resizable()
                            .scaledToFit()
                            .frame(width: 80, height: 80)
                            .foregroundColor(.gray)
                        Text("No models yet.")
                            .font(.headline)
                            .foregroundColor(.secondary)
                        Text("Tap the button above to create your first model.")
                            .font(.subheadline)
                            .multilineTextAlignment(.center)
                            .foregroundColor(.secondary)
                    }
                    .padding(.top, 40)
                } else {
                    List {
                        ForEach(modelStore.models) { model in
                            HStack {
                                if let thumb = model.thumbnail {
                                    Image(uiImage: thumb)
                                        .resizable()
                                        .frame(width: 50, height: 50)
                                        .cornerRadius(8)
                                } else {
                                    Color.gray.frame(width: 50, height: 50)
                                        .cornerRadius(8)
                                }
                                Text(model.name)
                            }
                        }
                        .onDelete(perform: modelStore.deleteModel)
                    }
                }
            }
            .padding()
            .navigationTitle("Generate")
        }
    }
}

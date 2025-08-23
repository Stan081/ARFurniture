//
//  ModelPickerView.swift
//  ARFurniture
//
//  Created by Stanley Egbe on 22/08/2025.
//

import SwiftUI

//struct ModelPickerView: View {
//    @ObservedObject var library: ModelLibrary
//    var onSelect: (ModelItem) -> Void
//
//    var body: some View {
//        ScrollView(.horizontal, showsIndicators: false) {
//            HStack(spacing: 16) {
//                ForEach(library.items) { item in
//                    Button {
//                        onSelect(item)
//                    } label: {
//                        VStack {
//                            if let uiImage = item.thumbnail {
//                                   Image(uiImage: uiImage)
//                                       .resizable()
//                                       .aspectRatio(contentMode: .fit)
//                                       .frame(width: 64, height: 64)
//                                       .clipShape(RoundedRectangle(cornerRadius: 8))
//                                       .shadow(radius: 2)
//                               } else {
//                                   // Provide a fallback view, since item.thumbnail is optional
//                                   Color.gray
//                                       .frame(width: 64, height: 64)
//                                       .clipShape(RoundedRectangle(cornerRadius: 8))
//                                       .shadow(radius: 2)
//                               }
//                               Text(item.name)
//                                   .font(.caption)
//                                   .foregroundColor(.primary)
//                        }
//                    }
//                }
//            }
//            .padding(.horizontal)
//        }
//        .background(.ultraThinMaterial)
//    }
//}

//
//  EmptyLibraryView.swift
//  ARFurniture
//
//  Created by Stanley Egbe on 22/08/2025.
//


import SwiftUI

struct EmptyLibraryView: View {
    var body: some View {
        VStack(spacing: 16) {
            Image(systemName: "arkit")
                .resizable()
                .scaledToFit()
                .frame(width: 80, height: 80)
                .foregroundColor(.gray)
            Text("No models available for placement.")
                .font(.headline)
                .foregroundColor(.secondary)
            Text("Switch to the Generate tab to create and store your first model.")
                .font(.subheadline)
                .multilineTextAlignment(.center)
                .foregroundColor(.secondary)
        }
        .padding(.top, 40)
    }
}

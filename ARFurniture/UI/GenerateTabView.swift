import SwiftUI
import RealityKit
import UniformTypeIdentifiers

struct GenerateTabView: View {
    @State private var ocError: String?
    @State private var session: ObjectCaptureSession?
    @State private var isShowingFileImporter = false

    // ✅ FIX: Construct the array of content types safely
    private var allowedFileTypes: [UTType] {
        // Start with known types and add failable ones, then remove any nils.
        return [.usdz, UTType("com.pixar.universal-scene-description-mobile")].compactMap { $0 }
    }

    var body: some View {
        VStack {
            if let err = ocError {
                if err.contains("not supported on this device") {
                    VStack(spacing: 20) {
                        Image(systemName: "exclamationmark.triangle.fill")
                            .font(.system(size: 50))
                            .foregroundColor(.orange)
                        
                        Text(err)
                            .font(.headline)
                            .multilineTextAlignment(.center)
                            .padding(.horizontal)
                        
                        Button(action: {
                            isShowingFileImporter = true
                        }) {
                            Label("Import from Device", systemImage: "square.and.arrow.down")
                        }
                        .buttonStyle(.borderedProminent)
                        .padding()
                    }
                } else {
                    Text(err)
                        .foregroundColor(.red)
                        .multilineTextAlignment(.center)
                        .padding()
                }
            } else if let session = session {
                ObjectCaptureView(session: session)
                    .frame(height: 300)
                    .cornerRadius(12)
                    .padding()
            } else {
                ProgressView("Checking device compatibility…")
                    .padding()
            }
        }
        .onAppear(perform: setupObjectCapture)
        .navigationTitle("Generate")
        .fileImporter(
            isPresented: $isShowingFileImporter,
            // ✅ Use the corrected array here
            allowedContentTypes: allowedFileTypes,
            allowsMultipleSelection: false
        ) { result in
            switch result {
            case .success(let urls):
                guard let selectedFileURL = urls.first else { return }
                print("Selected file URL: \(selectedFileURL)")
                // TODO: Add your logic here to load and process the imported model
            case .failure(let error):
                print("Error importing file: \(error.localizedDescription)")
            }
        }
    }

    private func setupObjectCapture() {
        if ObjectCaptureSession.isSupported {
            do {
                session = try ObjectCaptureSession()
            } catch {
                ocError = "Failed to create capture session:\n\(error.localizedDescription)"
            }
        } else {
            ocError = "Object Capture is not supported on this device."
        }
    }
}

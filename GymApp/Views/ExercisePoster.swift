import SwiftUI

// Imagen del ejercicio con AsyncImage y sus fases (P01).
struct ExercisePoster: View {
    let url: URL?

    var body: some View {
        Color(.quaternarySystemFill)
            .overlay {
                AsyncImage(url: url) { phase in
                    switch phase {
                    case .success(let image):
                        image
                            .resizable()
                            .scaledToFill()
                    case .failure:
                        placeholder(systemImage: "photo")
                    default:
                        if url == nil {
                            placeholder(systemImage: "dumbbell")
                        } else {
                            ProgressView()
                        }
                    }
                }
            }
            .clipped()
    }

    private func placeholder(systemImage: String) -> some View {
        Image(systemName: systemImage)
            .font(.largeTitle)
            .foregroundStyle(.secondary)
            .frame(maxWidth: .infinity, maxHeight: .infinity)
    }
}

#Preview {
    ExercisePoster(url: nil)
        .frame(width: 160, height: 180)
}

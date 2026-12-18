import SwiftUI

// Mi rutina en tiempo real con eliminación.
struct RoutineView: View {
    @Environment(RoutineViewModel.self) private var routine

    var body: some View {
        NavigationStack {
            List {
                ForEach(routine.items) { item in
                    HStack(spacing: 12) {
                        ExercisePoster(url: item.imageURL.flatMap(URL.init(string:)))
                            .frame(width: 60, height: 60)
                            .clipShape(.rect(cornerRadius: 8))
                        VStack(alignment: .leading) {
                            Text(item.name).font(.headline)
                            Text(item.category)
                                .font(.caption)
                                .foregroundStyle(.secondary)
                            Text(item.addedAt, format: .dateTime.day().month().hour().minute())
                                .font(.caption2)
                                .foregroundStyle(.secondary)
                        }
                    }
                    .swipeActions {
                        Button(role: .destructive) {
                            routine.remove(item)
                        } label: {
                            Label("Eliminar", systemImage: "trash")
                        }
                    }
                }
            }
            .overlay {
                if routine.items.isEmpty {
                    ContentUnavailableView("Tu rutina está vacía", systemImage: "figure.strengthtraining.traditional",
                                           description: Text("Agrega ejercicios desde su detalle."))
                }
            }
            .navigationTitle("Mi rutina")
        }
    }
}

#Preview {
    RoutineView()
        .environment(RoutineViewModel())
}

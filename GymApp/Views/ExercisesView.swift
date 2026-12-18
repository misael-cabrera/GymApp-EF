import SwiftUI

// Pantalla principal con la API de wger y sus estados.
struct ExercisesView: View {
    @State private var viewModel = ExercisesViewModel()
    private let columns = [GridItem(.adaptive(minimum: 150), spacing: 16)]

    var body: some View {
        NavigationStack {
            content
                .navigationTitle("Ejercicios")
                .navigationDestination(for: Exercise.self) { exercise in
                    ExerciseDetailView(exercise: exercise)
                }
                .toolbar {
                    ToolbarItem(placement: .topBarTrailing) {
                        Picker("Categoría", selection: $viewModel.selectedCategory) {
                            ForEach(ExerciseCategory.allCases) { category in
                                Text(category.title).tag(category)
                            }
                        }
                    }
                }
                .onChange(of: viewModel.selectedCategory) {
                    Task { await viewModel.loadExercises() }
                }
                .task { await viewModel.loadExercises() }
                .refreshable { await viewModel.loadExercises() }
        }
    }

    @ViewBuilder
    private var content: some View {
        switch viewModel.state {
        case .loading:
            ProgressView("Cargando ejercicios…")
                .frame(maxWidth: .infinity, maxHeight: .infinity)
        case .failed(let message):
            ContentUnavailableView {
                Label("No se pudo cargar", systemImage: "wifi.exclamationmark")
            } description: {
                Text(message)
            } actions: {
                Button("Reintentar") {
                    Task { await viewModel.loadExercises() }
                }
                .buttonStyle(.borderedProminent)
            }
        case .loaded(let exercises) where exercises.isEmpty:
            ContentUnavailableView("Sin ejercicios", systemImage: "dumbbell",
                                   description: Text("No hay ejercicios para esta categoría."))
        case .loaded(let exercises):
            ScrollView {
                LazyVGrid(columns: columns, spacing: 20) {
                    ForEach(exercises) { exercise in
                        NavigationLink(value: exercise) {
                            ExerciseCard(exercise: exercise)
                        }
                        .buttonStyle(.plain)
                        .frame(minWidth: 0, maxWidth: .infinity, alignment: .topLeading)
                        .clipped()
                    }
                }
                .padding()
            }
        }
    }
}

#Preview {
    ExercisesView()
        .environment(RoutineViewModel())
}

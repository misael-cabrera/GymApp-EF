import Foundation
import Observation

// Estados de la pantalla principal de ejercicios.
enum LoadState {
    case loading
    case loaded([Exercise])
    case failed(String)
}

@MainActor
@Observable
final class ExercisesViewModel {
    var state: LoadState = .loading
    var selectedCategory: ExerciseCategory = .chest

    private let service = ExerciseAPIService()

    func loadExercises() async {
        state = .loading
        do {
            let exercises = try await service.fetchExercises(category: selectedCategory)
            state = .loaded(exercises)
        } catch {
            state = .failed(error.localizedDescription)
        }
    }
}

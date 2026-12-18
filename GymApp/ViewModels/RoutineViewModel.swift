import Foundation
import Observation
import FirebaseFirestore

@MainActor
@Observable
final class RoutineViewModel {
    var items: [RoutineItem] = []
    var errorMessage: String?

    private let service = RoutineService()
    private var listener: ListenerRegistration?

    func contains(_ exercise: Exercise) -> Bool {
        items.contains { $0.exerciseId == exercise.id }
    }

    func add(_ exercise: Exercise) {
        guard !contains(exercise) else { return }
        do {
            try service.add(RoutineItem(exercise: exercise))
        } catch {
            errorMessage = error.localizedDescription
        }
    }

    func remove(_ item: RoutineItem) {
        guard let id = item.id else { return }
        Task {
            do {
                try await service.remove(id: id)
            } catch {
                errorMessage = error.localizedDescription
            }
        }
    }

    func startListening() {
        guard listener == nil else { return }
        listener = service.listen { [weak self] items in
            Task { @MainActor in self?.items = items }
        } onError: { [weak self] error in
            Task { @MainActor in self?.errorMessage = error.localizedDescription }
        }
    }

    func stopListening() {
        listener?.remove()
        listener = nil
    }
}

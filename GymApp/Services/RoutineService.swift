import Foundation
import FirebaseFirestore

// Lectura, escritura y borrado en Firestore para la rutina.
struct RoutineService {
    private var collection: CollectionReference {
        Firestore.firestore().collection("routine")
    }

    func add(_ item: RoutineItem) throws {
        _ = try collection.addDocument(from: item)
    }

    func remove(id: String) async throws {
        try await collection.document(id).delete()
    }

    func listen(onChange: @escaping ([RoutineItem]) -> Void,
                onError: @escaping (Error) -> Void) -> ListenerRegistration {
        collection
            .order(by: "addedAt", descending: true)
            .addSnapshotListener { snapshot, error in
                if let error {
                    onError(error)
                    return
                }
                let items = snapshot?.documents.compactMap { document in
                    try? document.data(as: RoutineItem.self)
                } ?? []
                onChange(items)
            }
    }
}

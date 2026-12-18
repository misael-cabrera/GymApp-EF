import SwiftUI

// Dos pestañas: Ejercicios (API wger) y Mi rutina (Firestore en tiempo real).
struct ContentView: View {
    @State private var routine = RoutineViewModel()

    var body: some View {
        TabView {
            ExercisesView()
                .tabItem { Label("Ejercicios", systemImage: "dumbbell") }
            RoutineView()
                .tabItem { Label("Mi rutina", systemImage: "list.bullet.rectangle") }
        }
        .environment(routine)
        // El listener permanece activo mientras la pestaña/vista está montada.
        .task { routine.startListening() }
        .onDisappear { routine.stopListening() }
        .alert("Error", isPresented: Binding(
            get: { routine.errorMessage != nil },
            set: { if !$0 { routine.errorMessage = nil } }
        )) {
            Button("OK", role: .cancel) {}
        } message: {
            Text(routine.errorMessage ?? "")
        }
    }
}

# Gym App · Evaluación final (EF) · Aula 3

Proyecto base. Lee el enunciado y las instrucciones (Blackboard) antes de empezar.

## Antes del examen

1. Agrega el `GoogleService-Info.plist` del proyecto de Firebase de tu equipo a la carpeta `GymApp` (bundle ID `pe.edu.cibertec.GymApp`).
2. Abre `GymApp.xcodeproj` y espera a que Xcode descargue **firebase-ios-sdk 11.15.0**.
3. Compila con ⌘B y ejecuta con ⌘R: la app debe abrir sin cerrarse.

## Ya viene listo (no lo modifiques)

| Archivo | Qué hace |
|---|---|
| `GymAppApp.swift` | `FirebaseApp.configure()` |
| `Models/Exercise.swift` | Modelo `Exercise` y `enum ExerciseCategory` |
| `Models/ExerciseDTO.swift` | DTOs de wger y `toExercise()` |
| `Services/ExerciseAPIService.swift` | `fetchExercises(category:) async throws -> [Exercise]` |
| `Data/SampleExercises.swift` | Datos de ejemplo para los `#Preview` |
| `firestore.rules` | Plantilla de reglas (P05) |

API: [wger](https://wger.de/api/v2/), gratis y sin clave. Muchos ejercicios no tienen imagen: muestra un ícono en su lugar.

## Integrantes

| Código | Apellidos y nombres |
|---|---|
| i202508030 | Cabrera Tumbay Huver Misael |

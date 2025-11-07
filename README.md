# Pokémon Search App

A simple Flutter application that allows searching Pokémon by name, browsing a paginated list of results, and viewing detailed Pokémon information.  
The app uses the public **PokeAPI** and is built following **Clean Architecture** principles with **BLoC** state management and **Dependency Injection** using `injectable`.

---

## 🛠 Technologies Used

- Flutter 3.22.3
- Dart 3.x
- BLoC (flutter_bloc)
- Freezed (immutable states + sealed classes)
- json_serializable (model generation)
- Dio + Retrofit (network communication)
- Injectable + GetIt (dependency injection)
- Mockito / bloc_test (unit + widget testing)

---

## ▶️ How to Run the App

### 1. Clone the repository
```bash
git clone https://github.com/Rahh93/pokemon_app.git
cd pokemon_app
flutter pub get
flutter pub run build_runner build --delete-conflicting-outputs
flutter run
flutter test



This app uses data from the PokeAPI:
https://pokeapi.co/api/v2/pokemon
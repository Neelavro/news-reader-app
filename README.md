# Assessment Task — Flutter News Reader App

A Flutter application built with **Clean Architecture** principles, featuring authentication and news browsing functionality powered by a mock API.

---

## Project Structure

```
lib/
├── core/
│   ├── constants.dart          # App-wide constants (API URLs, keys, etc.)
│   └── mock_api.dart           # Mock API service provider (ApiServiceProvider)
│
├── data/
│   ├── datasources/
│   │   ├── auth_datasource.dart    # Handles raw auth API calls
│   │   └── news_datasource.dart    # Handles raw news API calls
│   ├── models/
│   │   ├── news_model.dart         # News data model (JSON serialization)
│   │   └── user_model.dart         # User data model (JSON serialization)
│   └── repositories/
│       ├── auth_repository_impl.dart   # Implements AuthRepository (domain)
│       └── news_repository_impl.dart   # Implements NewsRepository (domain)
│
├── domain/
│   ├── entities/
│   │   ├── news_entity.dart        # Pure News business object
│   │   └── user_entity.dart        # Pure User business object
│   ├── repositories/
│   │   ├── auth_repository.dart    # Abstract auth repository contract
│   │   └── news_repository.dart    # Abstract news repository contract
│   └── usecases/
│       ├── auth_usecase.dart       # Login / logout business logic
│       └── news_usecase.dart       # Fetch / filter news business logic
│
├── presentation/
│   ├── screens/
│   │   ├── login_screen.dart       # Login UI
│   │   └── news_screen.dart        # News feed UI
│   └── widgets/                    # Shared reusable UI components
│
├── provider/
│   ├── auth_provider.dart          # ChangeNotifier for auth state
│   └── news_provider.dart          # ChangeNotifier for news state
│
├── app_router.dart                 # Named route definitions and generation
├── injection_container.dart        # Dependency injection setup (get_it)
└── main.dart                       # App entry point
```

---

## Architecture Overview

The project follows **Clean Architecture**, divided into three main layers:

### 1. Data Layer (`data/`)
Responsible for all data operations. Contains:
- **Datasources** — communicate with the mock API and return raw model objects.
- **Models** — extend domain entities and add JSON serialization/deserialization.
- **Repository implementations** — bridge datasources to the domain layer.

### 2. Domain Layer (`domain/`)
The core business logic layer with no Flutter dependencies. Contains:
- **Entities** — immutable Dart classes extending `Equatable` for value-based equality, representing core business objects.
- **Repository contracts** — abstract interfaces that define what data operations are available.
- **Use cases** — single-responsibility classes that orchestrate business rules using repositories.

### 3. Presentation Layer (`presentation/`)
Handles all UI rendering and user interaction. Contains:
- **Screens** — full-page views (`LoginScreen`, `NewsScreen`).
- **Widgets** — smaller reusable UI components.
- **Providers** — `ChangeNotifier` classes that manage state and communicate with use cases.

---

## State Management

The app uses the **Provider** package (`provider`) for state management. Each feature has a dedicated provider (`AuthProvider`, `NewsProvider`) that exposes state to the widget tree and delegates business logic to its corresponding use case.

---

## Dependency Injection

Dependencies are wired using **get_it** in `injection_container.dart`. The registration order is:

1. `ApiServiceProvider` (mock API) — singleton
2. Datasources — singletons, receive the API provider
3. Repository implementations — singletons, receive datasources
4. Use cases — singletons, receive repositories
5. Providers — factories (new instance per request), injected into the widget tree via `MultiProvider` in `main.dart`

---

## Routing

Named routes are managed in `app_router.dart` via `AppRouter.generateRoute`. Available routes:

| Route     | Screen        |
|-----------|---------------|
| `/login`  | `LoginScreen` |
| `/news`   | `NewsScreen`  |

The initial route is `/login`.

---

## Getting Started

### Prerequisites
- Flutter SDK ≥ 3.35.4
- Dart ≥ 3.9.2

### Installation

```bash
# Clone the repository
git clone https://github.com/Neelavro/news-reader-app
cd assessment_task

# Install dependencies
flutter pub get

# Run the app
flutter run
```

---

## Key Dependencies

| Package    | Purpose                        |
|------------|--------------------------------|
| `provider` | State management               |
| `get_it`   | Dependency injection container |

---

## Notes

- The app uses a **mock API** (`mock_api.dart`) instead of real network calls, making it fully self-contained and runnable without a backend.
- The separation between `models` (data layer) and `entities` (domain layer) ensures the domain remains decoupled from serialization concerns.
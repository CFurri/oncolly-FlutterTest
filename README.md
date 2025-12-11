# Oncolly - Clean Architecture Project

This is a Flutter project configured with Clean Architecture and Riverpod state management.

## 📁 Project Structure

This project uses **Feature-Based Clean Architecture**, organizing code by features (modules) rather than layers. This approach is more scalable for healthcare applications.

```
lib/
├── core/                        # Shared utilities across all features
│   ├── constants/              # Application constants
│   ├── error/                  # Error handling (failures & exceptions)
│   ├── network/                # Network client configuration (Dio)
│   ├── usecases/               # Base use case classes
│   └── utils/                  # Utility functions
│
├── features/                    # Feature modules
│   ├── auth/                   # Authentication feature
│   │   ├── data/              # Auth services, repositories implementation
│   │   ├── domain/            # User, Token models
│   │   └── presentation/
│   │       ├── controllers/   # Riverpod controllers (state management)
│   │       └── screens/       # Login, Register screens
│   │
│   └── home/                   # Home feature
│       ├── data/              # Home data services
│       ├── domain/            # Home models
│       └── presentation/
│           ├── controllers/   # Home controllers
│           └── screens/       # Home screen
│
├── injection_container.dart    # Dependency injection setup (GetIt)
└── main.dart                   # App entry point
```

## 🚀 Getting Started

### Prerequisites
- Flutter SDK 3.10.3 or higher
- Dart 3.0 or higher

### Installation

1. Get dependencies:
```bash
flutter pub get
```

2. Run code generation (when needed):
```bash
flutter pub run build_runner build --delete-conflicting-outputs
```

3. Run the app:
```bash
flutter run
```

## 📦 Dependencies

### Production Dependencies
- **flutter_riverpod** - State management
- **riverpod_annotation** - Code generation for providers
- **dio** - HTTP client
- **get_it** - Dependency injection
- **dartz** - Functional programming (Either, Option, etc.)
- **freezed_annotation** - Immutable models
- **json_annotation** - JSON serialization
- **equatable** - Value equality
- **flutter_secure_storage** - Secure local storage for sensitive data
- **email_validator** - Email validation

## 🏗️ Architecture Benefits

✅ **Feature Isolation** - Each feature is self-contained and independent  
✅ **Scalability** - Easy to add new features without affecting existing ones  
✅ **Team Collaboration** - Different teams can work on different features  
✅ **Testability** - Each feature can be tested independently  
✅ **Maintainability** - Clear boundaries between features  
✅ **Healthcare Ready** - Structure supports medical data separation and HIPAA compliance  
✅ **Type Safety** - Compile-time checks reduce runtime errors  
✅ **Modern Stack** - Latest Flutter and Dart best practicesses

### Dev Dependencies
- **build_runner** - Code generation
- **riverpod_generator** - Generate providers
- **freezed** - Generate immutable classes
- **json_serializable** - Generate JSON serialization code
- **flutter_lints** - Linting rules

## 🏗️ Architecture

This project follows **Feature-Based Clean Architecture**, where each feature is a self-contained module with its own layers:

### Feature Structure
Each feature (e.g., `auth`, `home`) contains:

#### 1. **Domain Layer** (`domain/`)
- **Entities/Models**: Pure business objects
- **Repositories**: Interfaces for data access (abstractions)
- **Use Cases**: Business logic implementation

#### 2. **Data Layer** (`data/`)
- **Models**: Data transfer objects (DTOs)
- **Data Sources**: Remote (API) and Local (DB/Cache) implementations
- **Repositories**: Implementation of domain repository interfaces

#### 3. **Presentation Layer** (`presentation/`)
- **Controllers**: Riverpod providers for state management
- **Screens**: Full-screen UI widgets
- **Widgets**: Reusable UI components specific to this feature

### Core Layer
Shared functionality used across all features:
- Utilities, constants, and base classes
- Error handling (Failures & Exceptions)
- Network configuration (Dio setup)
- Base use case classes

## 🧪 Testing

Run tests:
```bash
flutter test
```

## 📝 Code Generation

When you add new models with Freezed or Riverpod providers with annotations:

```bash
# Watch for changes and rebuild automatically
flutter pub run build_runner watch

# Build once
flutter pub run build_runner build --delete-conflicting-outputs
```

## 🎯 Next Steps

### 1. Authentication Feature
   - Create User and Token models in `lib/features/auth/domain/`
   - Implement AuthService in `lib/features/auth/data/`
   - Create LoginController in `lib/features/auth/presentation/controllers/`
   - Build Login and Register screens in `lib/features/auth/presentation/screens/`

### 2. Setup Core Services
   - Configure API base URL in `lib/core/constants/constants.dart`
   - Add authentication interceptor to Dio in `lib/core/network/`
   - Register dependencies in `lib/injection_container.dart`

### 3. Home Feature
   - Design home screen UI for healthcare data
   - Implement navigation between features
   - Add patient data displays or medical information

### 4. Build Additional Features
   - Medical records feature
   - Appointments feature
   - Patient profile feature

## 📚 Resources

- [Flutter Documentation](https://docs.flutter.dev/)
- [Riverpod Documentation](https://riverpod.dev/)
- [Clean Architecture](https://blog.cleancoder.com/uncle-bob/2012/08/13/the-clean-architecture.html)
- [Freezed Package](https://pub.dev/packages/freezed)
- [Dio Package](https://pub.dev/packages/dio)

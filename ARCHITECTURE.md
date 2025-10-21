# Clean Architecture - Bills Feature

This document explains the architecture refactoring that separates concerns into proper layers.

## Architecture Layers

### 1. **Domain Layer** (`lib/features/bills/domain/`)
The core business logic layer, independent of external frameworks.

#### Entities (`domain/entities/`)
- `Bill` - Pure business entity representing a bill
- `FlipperConfig` - Pure business entity for flipper animation configuration

#### Repositories (`domain/repositories/`)
- `BillRepository` - Abstract interface defining what data operations are available
  - `fetchBills()` - Returns domain entities

### 2. **Data Layer** (`lib/features/bills/data/`)
Handles data sources and implements domain contracts.

#### Models (`data/models/`)
- `BillModel` - Data transfer object for JSON serialization (uses Freezed)
- `FlipperConfigModel` - DTO for flipper config
- `BillResponse` - Complete API response structure
- Contains `toEntity()` methods to convert DTOs → Domain Entities

#### Repositories (`data/repositories/`)
- `BillRepositoryImpl` - Concrete implementation of domain repository
  - Implements `BillRepository` interface
  - Handles API calls via `ApiClient`
  - Maps data models to domain entities
  - Contains `fetchBillResponse()` for getting raw API response

### 3. **Presentation Layer** (`lib/features/bills/presentation/`)
UI components and state management.

#### Providers (`presentation/providers/`)
- `BillProvider` - State management using ChangeNotifier
  - Depends on `BillRepository` (domain interface)
  - Works with domain entities (`Bill`)
  - Manages loading states and error handling

#### Widgets (`presentation/widgets/`)
- `BillCard` - Displays a single bill (uses domain `Bill` entity)
- `FlipperTextWidget` - Animated text widget (uses domain `FlipperConfig`)
- `CardCarousel` - Carousel component

#### Screens (`presentation/screens/`)
- `BillsScreen` - Main bills screen

## Data Flow

```
API Response (JSON)
    ↓
BillResponse (Data Model)
    ↓
BillModel.fromCardBody() → toEntity()
    ↓
Bill (Domain Entity)
    ↓
BillProvider (State Management)
    ↓
UI Widgets (Bill Card, etc.)
```

## Benefits of This Architecture

### 1. **Separation of Concerns**
- Domain layer knows nothing about data sources or UI
- Data layer handles API/JSON, independent of business logic
- Presentation layer only deals with domain entities

### 2. **Testability**
- Domain entities are pure Dart classes (easy to test)
- Repository interface can be mocked
- Business logic is independent of frameworks

### 3. **Maintainability**
- Changes to API structure only affect data layer
- Business rules stay in domain layer
- UI changes don't affect business logic

### 4. **Flexibility**
- Easy to swap data sources (e.g., API → Local DB)
- Easy to add new features without breaking existing code
- Domain layer can be shared across platforms

## Dependency Rule

```
Presentation → Domain ← Data
```

- Presentation depends on Domain
- Data depends on Domain
- Domain depends on nothing (pure business logic)

## Example Usage

### Provider Setup (main.dart)
```dart
final repositoryImpl = BillRepositoryImpl(apiClient);

MultiProvider(
  providers: [
    Provider<BillRepository>(create: (_) => repositoryImpl),
    Provider<BillRepositoryImpl>(create: (_) => repositoryImpl),
  ],
  ...
)
```

### Using in Provider
```dart
class BillProvider extends ChangeNotifier {
  final BillRepository _repository;
  List<Bill> _bills = []; // Domain entities
  
  Future<void> fetchBills() async {
    _bills = await _repository.fetchBills();
    // Bills are domain entities, ready to use
  }
}
```

### Using in Widgets
```dart
class BillCard extends StatelessWidget {
  final Bill bill; // Domain entity
  
  // Access properties directly
  Text(bill.name)
  Text(bill.amount)
  FlipperTextWidget(config: bill.flipperConfig)
}
```

## Key Files

- **Domain Entities**: `lib/features/bills/domain/entities/bill.dart`
- **Domain Repository**: `lib/features/bills/domain/repositories/bill_repository.dart`
- **Data Models**: `lib/features/bills/data/models/bill_model.dart`
- **Repository Impl**: `lib/features/bills/data/repositories/bill_repository.dart`
- **State Management**: `lib/features/bills/presentation/providers/bill_provider.dart`

## Migration Summary

### Before (Mixed Concerns)
- `BillModel` (data model) used directly in UI
- No clear separation between data and business logic
- Hard to test, hard to maintain

### After (Clean Architecture)
- Domain entities (`Bill`) used in UI
- Clear layer boundaries
- Data models handle JSON, domain entities handle business logic
- Easy to test, easy to maintain, easy to extend


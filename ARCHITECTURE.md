# Architecture Documentation

## Overview

This Flutter application follows **Clean Architecture** principles with clear separation of concerns across three main layers: Domain, Data, and Presentation.

## Layer Structure

### 1. Domain Layer (`lib/domain/`)

The innermost layer containing business logic and entities. This layer has no dependencies on other layers.

#### Entities (`lib/domain/entities/`)
- **`random_image.dart`**: Pure Dart class representing a random image
  - Contains only the image URL
  - No external dependencies
  - Immutable by design

#### Repositories (`lib/domain/repositories/`)
- **`image_repository.dart`**: Abstract interface for image operations
  - Defines `getRandomImage()` method
  - Returns domain entities
  - Implementation details are hidden

### 2. Data Layer (`lib/data/`)

Handles data operations and external communications. Implements domain repository interfaces.

#### Models (`lib/data/models/`)
- **`random_image_model.dart`**: Data transfer object with JSON serialization
  - Uses `@freezed` annotation for immutability
  - Includes `fromJson` factory for deserialization
  - Converts to domain entity via `toEntity()` method
  - Generated files: `random_image_model.freezed.dart`, `random_image_model.g.dart`

#### Data Sources (`lib/data/datasources/`)
- **`image_remote_data_source.dart`**: API communication layer
  - Abstract interface: `ImageRemoteDataSource`
  - Implementation: `ImageRemoteDataSourceImpl`
  - Uses `http.Client` for network requests
  - Handles API endpoint: `https://november7-730026606190.europe-west1.run.app/image`
  - Returns data models, not domain entities

#### Repository Implementations (`lib/data/repositories/`)
- **`image_repository_impl.dart`**: Concrete implementation of `ImageRepository`
  - Depends on `ImageRemoteDataSource`
  - Converts data models to domain entities
  - Handles error cases

### 3. Presentation Layer (`lib/presentation/`)

Handles UI and state management using Riverpod.

#### State (`lib/presentation/state/`)
- **`image_state.dart`**: Freezed union type for type-safe state management
  - `initial`: Initial state before any data is loaded
  - `loading`: Loading state with optional previous image/color
  - `loaded`: Success state with image and dominant color
  - `error`: Error state with message and optional previous image/color
  - Generated file: `image_state.freezed.dart`

#### Providers (`lib/presentation/providers/`)
- **`image_providers.dart`**: Riverpod providers for dependency injection
  - `httpClientProvider`: Provides HTTP client instance
  - `imageRemoteDataSourceProvider`: Provides remote data source
  - `imageRepositoryProvider`: Provides repository implementation
  - Uses `@riverpod` annotation for code generation
  - Generated file: `image_providers.g.dart`

#### Notifiers (`lib/presentation/notifiers/`)
- **`image_notifier.dart`**: State management with Riverpod
  - Extends `Notifier<ImageState>`
  - `fetchRandomImage()`: Fetches new image and extracts color
  - `_extractDominantColor()`: Uses `palette_generator` for color extraction
  - Handles loading, success, and error states
  - Generated file: `image_notifier.g.dart`

#### Screens (`lib/presentation/screens/`)
- **`home_screen.dart`**: Main UI screen
  - Displays square image centered on screen
  - "Another" button to fetch new images
  - Adaptive background based on image colors
  - Smooth transitions and animations
  - Loading and error states
  - Uses `CachedNetworkImage` for efficient image loading

## Data Flow

```
User Action (Tap "Another" button)
    ↓
HomeScreen (UI)
    ↓
ImageNotifier.fetchRandomImage()
    ↓
ImageRepository.getRandomImage()
    ↓
ImageRepositoryImpl
    ↓
ImageRemoteDataSource.getRandomImage()
    ↓
HTTP Request to API
    ↓
RandomImageModel (JSON → Model)
    ↓
RandomImage (Model → Entity)
    ↓
Extract Dominant Color (palette_generator)
    ↓
Update ImageState
    ↓
UI Rebuilds with new image and background
```

## Dependency Flow

```
Presentation Layer
    ↓ (depends on)
Domain Layer
    ↑ (implemented by)
Data Layer
```

- **Presentation** depends on **Domain** (uses entities and repository interfaces)
- **Data** depends on **Domain** (implements repository interfaces)
- **Domain** has no dependencies (pure business logic)

## State Management

### Riverpod with Code Generation

- Uses `@riverpod` annotation for providers
- Automatic provider generation
- Type-safe dependency injection
- Automatic disposal of resources

### Freezed for Immutable State

- Union types for different states
- Pattern matching with `when` and `maybeMap`
- Immutability by default
- Copy-with functionality

## Key Design Decisions

1. **Clean Architecture**: Ensures testability and maintainability
2. **Riverpod**: Modern, compile-safe state management
3. **Freezed**: Type-safe state with union types
4. **Code Generation**: Reduces boilerplate and errors
5. **Repository Pattern**: Abstracts data sources
6. **Dependency Injection**: Loose coupling between layers

## Testing Strategy

- **Unit Tests**: Test domain entities and repository interfaces
- **Widget Tests**: Test UI components in isolation
- **Integration Tests**: Test complete user flows
- **Mock Data Sources**: Use Riverpod's override capability for testing

## Future Enhancements

- Add local caching with Hive or Drift
- Implement favorites functionality
- Add image sharing capabilities
- Support for image categories/filters
- Offline mode with cached images


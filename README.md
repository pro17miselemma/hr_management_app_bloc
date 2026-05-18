# HR Management App (BLoC + Dio)

A modern HR Management application built with Flutter that demonstrates full CRUD (Create, Read, Update, Delete) operations by interacting with the JSONPlaceholder API.

## Features

- **Employee Management**: View, add, update, and delete employee records.
- **State Management**: Implemented using the latest `flutter_bloc` for predictable state transitions.
- **Networking**: Utilizes the `dio` package for efficient and robust HTTP requests.
- **Dynamic Avatars**: Automatically generates user avatars based on employee names using the UI Avatars API.
- **Clean Architecture**: Organized into a maintainable structure with a clear separation of concerns (Core, Features, Data, Presentation).
- **Error Handling**: Comprehensive error handling for network failures and server responses.
- **Loading States**: Visual feedback during asynchronous operations.

## Tech Stack

- **Framework**: [Flutter](https://flutter.dev/)
- **State Management**: [flutter_bloc](https://pub.dev/packages/flutter_bloc)
- **Networking**: [dio](https://pub.dev/packages/dio)
- **API**: [JSONPlaceholder](https://jsonplaceholder.typicode.com/)
- **Routing**: [go_router](https://pub.dev/packages/go_router)

## Project Structure

```text
lib/
├── core/
│   ├── bloc/          
│   ├── constants/     
│   ├── models/        
│   ├── repositories/  
│   ├── services/      
│   └── routing/       
└── features/
    └── presentation/  
```

## Screenshots

| Employee List | Add/Edit Employee |
| :---: | :---: |
| ![List Screen](/assets/screenshots/home.png) | ![New Employee Screen](/assets/screenshots/add_new.png) |

## ⚙️ Getting Started

### Prerequisites

- Flutter SDK (latest stable version)
- Dart SDK
- An Android/iOS emulator or physical device

### Installation

1.  **Clone the repository**:
    ```bash
    git clone <your-repository-link>
    cd hr_management_app_bloc
    ```

2.  **Install dependencies**:
    ```bash
    flutter pub get
    ```

3.  **Run the application**:
    ```bash
    flutter run
    ```
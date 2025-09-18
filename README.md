# Flutter Swift Task - Web3 Marketplace E-commerce App

A modern, immersive e-commerce mobile app for Web3.0 marketplaces built with Flutter and native Swift/Kotlin integration.

## 🚀 Features

### 📱 Core Features
- **Product Listing**: Grid/List view with smooth scrolling and animations
- **Product Details**: Comprehensive product information with reviews and related products
- **User Authentication**: Secure login/register with session persistence
- **Profile Management**: User profile with device information
- **Favorites System**: Persistent favorites with Riverpod state management
- **Modern UI/UX**: Clean, responsive design with dark/light mode support

### 🛠️ Technical Features
- **Clean Architecture**: Feature-based MVVM architecture
- **State Management**: Riverpod for reactive state management
- **Navigation**: GoRouter for smooth navigation and protected routes
- **API Integration**: RESTful API integration with error handling
- **Native Integration**: Swift/Kotlin MethodChannel for device information
- **Secure Storage**: Flutter Secure Storage for session persistence
- **Responsive Design**: Optimized for all screen sizes

## 🏗️ Architecture

### Project Structure
```
lib/
├── app/
│   ├── core/
│   │   ├── design_system/          # App colors, themes, typography
│   │   ├── logic/
│   │   │   ├── data_state/         # DataState and Result types
│   │   │   └── repository/         # Repository patterns and network helpers
│   │   ├── navigation/             # App routing configuration
│   │   ├── providers/              # Global providers and services
│   │   └── ui_components/          # Reusable UI components
│   └── features/
│       ├── authentication/        # Login, register, auth logic
│       ├── onboarding/            # App onboarding screens
│       ├── products/              # Product listing, details, search
│       ├── profile/               # User profile and settings
│       └── splash/                # Splash screen with navigation logic
```

### MVVM Pattern
- **Model**: Data models with JSON serialization
- **View**: Flutter widgets and screens
- **ViewModel**: Riverpod providers and state management
- **Repository**: Data access layer with network operations

## 🛠️ Tech Stack

### Frontend
- **Flutter**: Cross-platform mobile development
- **Dart**: Programming language
- **Riverpod**: State management and dependency injection
- **GoRouter**: Navigation and routing

### Backend Integration
- **REST API**: Product data from EscuelaJS API
- **HTTP/Dio**: Network requests and caching
- **JSON Serialization**: Automatic model serialization

### Native Integration
- **Swift**: iOS device information
- **Kotlin**: Android device information
- **MethodChannel**: Flutter-native communication

### Storage & Security
- **Flutter Secure Storage**: Encrypted local storage
- **Session Management**: Persistent user sessions
- **Error Handling**: Comprehensive error management

## 📦 Dependencies

### Core Dependencies
```yaml
dependencies:
  flutter: ^3.24.0
  flutter_riverpod: ^2.6.1
  go_router: ^14.8.1
  dio: ^5.7.0
  flutter_secure_storage: ^9.2.2
  cached_network_image: ^3.4.1
  shimmer: ^3.0.0
  lottie: ^3.1.2
  flutter_staggered_grid_view: ^0.7.0
  smooth_page_indicator: ^1.2.0
  equatable: ^2.0.5
```

### Development Dependencies
```yaml
dev_dependencies:
  flutter_test: ^3.24.0
  build_runner: ^2.5.4
  riverpod_generator: ^2.6.5
  json_annotation: ^4.9.0
  json_serializable: ^6.9.5
```

## 🚀 Getting Started

### Prerequisites
- Flutter SDK (3.24.0 or higher)
- Dart SDK (3.5.0 or higher)
- Android Studio / Xcode
- Git

### Installation

1. **Clone the repository**
   ```bash
   git clone https://github.com/ayaznazir/flutter_swift_task.git
   cd flutter_swift_task
   ```

2. **Install dependencies**
   ```bash
   flutter pub get
   ```

3. **Generate code**
   ```bash
   flutter packages pub run build_runner build
   ```

4. **Run the app**
   ```bash
   flutter run
   ```

### Platform Setup

#### iOS
- Open `ios/Runner.xcworkspace` in Xcode
- Configure signing and certificates
- Run on iOS simulator or device

#### Android
- Open project in Android Studio
- Configure SDK and build tools
- Run on Android emulator or device

## 📱 Screenshots

### Authentication Flow
- **Splash Screen**: Modern animated splash with navigation logic
- **Onboarding**: Clean onboarding experience
- **Login/Register**: Secure authentication forms

### Product Experience
- **Product Listing**: Grid and list views with search
- **Product Details**: Comprehensive product information
- **Favorites**: Persistent favorites management

### Profile & Settings
- **Profile Screen**: User information and device details
- **Settings**: App preferences and logout

## 🔧 Configuration

### API Configuration
The app uses the EscuelaJS API for product data:
- **Base URL**: `https://api.escuelajs.co/api/v1`
- **Products**: `/products`
- **Categories**: `/categories`

### Storage Keys
- `user_token`: Authentication token
- `user_data`: User profile data
- `favorites`: User favorites
- `onboarding_completed`: Onboarding status

## 🧪 Testing

### Run Tests
```bash
flutter test
```

### Test Coverage
```bash
flutter test --coverage
```

## 📦 Building for Production

### Android
```bash
flutter build apk --release
```

### iOS
```bash
flutter build ios --release
```

## 🤝 Contributing

1. Fork the repository
2. Create a feature branch (`git checkout -b feature/amazing-feature`)
3. Commit your changes (`git commit -m 'Add some amazing feature'`)
4. Push to the branch (`git push origin feature/amazing-feature`)
5. Open a Pull Request

## 📄 License

This project is licensed under the MIT License - see the [LICENSE](LICENSE) file for details.

## 👨‍💻 Author

**Ayaz Nazir**
- GitHub: [@ayaznazir](https://github.com/ayaznazir)

## 🙏 Acknowledgments

- [EscuelaJS API](https://api.escuelajs.co/) for product data
- Flutter team for the amazing framework
- Riverpod team for state management
- All open-source contributors

## 📞 Support

If you have any questions or need help, please:
- Open an issue on GitHub
- Contact the author
- Check the documentation

---

**Built with ❤️ using Flutter**
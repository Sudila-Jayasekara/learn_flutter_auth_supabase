# Flutter Authentication App

A complete Flutter authentication application built with Supabase, featuring email verification, Google sign-in, and password reset functionality.

## Features

### 🔐 Authentication
- **Sign Up** - Create account with email and password
- **Sign In** - Login with email/password or Google
- **Email Verification** - OTP-based email confirmation
- **Forgot Password** - Reset password with OTP verification
- **Logout** - Secure session management

### 🏗️ Architecture
- **Clean Architecture** - Separation of concerns with layers
- **BLoC Pattern** - State management with flutter_bloc
- **Supabase Backend** - Authentication and user management
- **Go Router** - Declarative routing with navigation guards

### 📱 UI/UX
- **Material Design 3** - Modern UI with light/dark theme support
- **Responsive Design** - Works on mobile, tablet, and desktop
- **Loading States** - Visual feedback for all operations
- **Form Validation** - Real-time input validation

## Tech Stack

- **Flutter** - Cross-platform UI framework
- **Supabase** - Backend-as-a-Service for authentication
- **BLoC** - State management
- **Go Router** - Navigation and routing
- **Google Sign-In** - OAuth authentication
- **Pinput** - OTP input field

## Getting Started

### Prerequisites
- Flutter SDK (3.0.0 or higher)
- Dart SDK
- Supabase account

### Installation

1. **Clone the repository**
   ```bash
   git clone <your-repo-url>
   cd boarding
   ```

2. **Install dependencies**
   ```bash
   flutter pub get
   ```

3. **Setup Supabase**
   - Create a new project at [supabase.com](https://supabase.com)
   - Copy your project URL and anon key
   - Update `lib/core/secrets/supabase_secrets.dart` with your credentials

4. **Configure Email Templates**
   - Go to Supabase Dashboard > Authentication > Email Templates
   - Replace `{{ .ConfirmationURL }}` with `{{ .Token }}` for OTP-based verification
   - See [EMAIL_SETUP_GUIDE.md](EMAIL_SETUP_GUIDE.md) for detailed instructions

5. **Run the app**
   ```bash
   flutter run
   ```

## Project Structure

```
lib/
├── core/                     # Core functionality
│   ├── common/              # Shared widgets and cubits
│   ├── router/              # App routing configuration
│   ├── secrets/             # API keys and secrets
│   └── theme/               # App theming
├── features/                # Feature modules
│   ├── auth/               # Authentication feature
│   │   ├── data/           # Data sources and repositories
│   │   ├── domain/         # Entities and use cases
│   │   └── presentation/   # UI and state management
│   └── home/               # Home page feature
└── init_dependencies.dart   # Dependency injection
```

## Authentication Flow

1. **Sign Up** → Email verification with OTP → Home page
2. **Sign In** → Direct to home page (if email verified)
3. **Forgot Password** → Email with reset OTP → Set new password → Sign in

## Screenshots

*Add your app screenshots here*

## Contributing

1. Fork the project
2. Create your feature branch (`git checkout -b feature/amazing-feature`)
3. Commit your changes (`git commit -m 'Add some amazing feature'`)
4. Push to the branch (`git push origin feature/amazing-feature`)
5. Open a Pull Request

## License

This project is licensed under the MIT License - see the [LICENSE](LICENSE) file for details.

## Support

If you have any questions or need help, please open an issue or contact [your-email@example.com].

---

Built with ❤️ using Flutter and Supabase
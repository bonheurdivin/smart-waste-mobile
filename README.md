# Smart Waste Collection System — Mobile App

A Flutter mobile app for residents to interact with the Smart Waste Collection System platform.

## 🛠️ Tech Stack
- Flutter 3.44.0
- Dart 3.12.0
- Provider (State Management)
- HTTP (API calls)
- Shared Preferences (Local Storage)
- Google Fonts (Inter)
- Deployed as Android APK

## ✨ Features
- Resident registration and secure login
- JWT token authentication with auto-refresh
- Home dashboard with pickup summary and stats
- Complete pickup history with status tracking
- On-demand pickup request with date/time/waste type selection
- Pickup detail view with worker information
- Star rating system for completed pickups
- Payment history with outstanding balance display
- Mobile Money payment confirmation flow (pending → approved)
- Push notification history
- Complaint submission with issue type selection
- Profile management with personal information
- Password change with current password verification
- Language selection (English / Kinyarwanda)
- Pull-to-refresh on all screens
- Offline-graceful error handling

## 📱 Screens
| Screen | Description |
|--------|-------------|
| Login | Resident secure login |
| Register | New resident registration |
| Forgot Password | OTP-based password reset |
| Home | Dashboard with recent pickups and stats |
| Pickup History | Full list of all pickups |
| Pickup Detail | Detailed view + rating system |
| Request Pickup | On-demand pickup request form |
| Payments | Payment history + MoMo confirmation |
| Notifications | Push notification history |
| Profile | Personal info + account settings |
| Report Issue | Complaint submission form |

## 🚀 Installation

### Requirements
- Flutter 3.x
- Android Studio
- Android device (Android 8.0+) or emulator

### Steps
1. Clone the repository:
```bash
   git clone https://github.com/bonheurdivin/smart-waste-mobile.git
   cd smart-waste-mobile
```
2. Install dependencies:
```bash
   flutter pub get
```
3. For local development update API URL in `lib/config/api.dart`:
```dart
   static const String baseUrl = 'http://YOUR_COMPUTER_IP/smart-waste-api/api/v1';
```
4. Run the app:
```bash
   flutter run
```

### Production APK
The production APK connects to the live Railway backend automatically.

To build production APK:
```bash
flutter build apk --release
```

APK location:
build/app/outputs/flutter-apk/app-release.apk

## 🔐 Default Credentials
Phone: +250788123456
Password: password123

## 📁 Project Structure
smart-waste-mobile/
├── lib/
│   ├── config/
│   │   └── api.dart
│   ├── providers/
│   │   └── auth_provider.dart
│   ├── screens/
│   │   ├── auth/
│   │   │   ├── login_screen.dart
│   │   │   ├── register_screen.dart
│   │   │   └── forgot_password_screen.dart
│   │   ├── home/
│   │   │   └── home_screen.dart
│   │   ├── pickups/
│   │   │   ├── pickup_history_screen.dart
│   │   │   ├── pickup_detail_screen.dart
│   │   │   └── request_pickup_screen.dart
│   │   ├── payments/
│   │   │   └── payments_screen.dart
│   │   ├── notifications/
│   │   │   └── notifications_screen.dart
│   │   ├── profile/
│   │   │   └── profile_screen.dart
│   │   └── complaints/
│   │       └── complaint_screen.dart
│   ├── widgets/
│   │   ├── custom_button.dart
│   │   ├── custom_input.dart
│   │   └── status_chip.dart
│   └── main.dart
└── README.md

## 🌐 Backend API
https://smart-waste-collector.up.railway.app/api/v1

## 👨‍💻 Author
**Divin** — Internship Project 2026
- GitHub: [@bonheurdivin](https://github.com/bonheurdivin)
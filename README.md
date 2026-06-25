# Smart Waste Collection System — Mobile App

A Flutter mobile app for residents to interact with the Smart Waste Collection System.

## Tech Stack
- Flutter 3.x
- Dart
- Provider (State Management)
- HTTP (API calls)
- Shared Preferences (Local Storage)
- Google Fonts

## Features
- Resident registration and login
- Home dashboard with pickup summary
- Pickup history and details
- On-demand pickup requests
- Pickup rating system
- Payment history and mobile money confirmation
- Push notifications
- Complaint submission
- Profile management
- Change password
- Language selection (English/Kinyarwanda)

## Screens
| Screen | Description |
|--------|-------------|
| Login | Resident login |
| Register | New resident registration |
| Forgot Password | Password reset |
| Home | Dashboard with recent pickups |
| Pickup History | List of all pickups |
| Pickup Detail | Full pickup info + rating |
| Request Pickup | On-demand pickup form |
| Payments | Payment history + MoMo confirmation |
| Notifications | Push notification history |
| Profile | User info + settings |
| Report Issue | Submit complaint |

## Installation

### Requirements
- Flutter 3.x
- Android Studio
- Android device or emulator (Android 8.0+)

### Steps
1. Clone the repository:
```bash
   git clone https://github.com/bonheurdivin/smart-waste-mobile.git
```
2. Install dependencies:
```bash
   cd smart-waste-mobile
   flutter pub get
```
3. Update API URL in `lib/config/api.dart`:
```dart
   static const String _ip = 'YOUR_COMPUTER_IP';
```
4. Run the app:
```bash
   flutter run
```

### Default Resident Credentials

Phone: +250788123456

Password: password123

> Make sure the backend API is running and your phone is on the same WiFi as your computer.

## Project Structure
smart-waste-mobile/

├── lib/

│   ├── config/

│   │   └── api.dart

│   ├── models/

│   ├── providers/

│   │   └── auth_provider.dart

│   ├── screens/

│   │   ├── auth/

│   │   ├── home/

│   │   ├── pickups/

│   │   ├── payments/

│   │   ├── notifications/

│   │   ├── profile/

│   │   └── complaints/

│   ├── services/

│   ├── widgets/

│   │   ├── custom_button.dart

│   │   ├── custom_input.dart

│   │   └── status_chip.dart

│   └── main.dart

└── README.md

## Author
Divin — Internship Project 2026

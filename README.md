# Care Loop

Care Loop is a Flutter application prototype for caregivers to connect to and manage patient profiles. It includes onboarding, account flows, QR scanning for camera setup, and patient profile screens.

> Authentication and patient data currently use in-memory demo services. Connect a backend and persistent storage before using the app with real accounts or patient data.

## Features

- Splash and three-step onboarding flow
- Sign up, login, forgot password, OTP verification, and password reset screens
- Form validation and password visibility controls
- Patient home, patient list, profile, and patient detail flows
- Add a patient manually or start a new camera connection
- Scan a QR code with the device camera to fill the camera IP address field
- Select an optional patient photo from the device gallery
- Responsive layouts for phones, tablets, and desktop-sized windows

## Requirements

- Flutter SDK compatible with the Dart constraint in `pubspec.yaml` (`^3.10.3`)
- Android Studio or another Android SDK installation for Android builds
- A physical device or emulator for camera-based QR scanning

## Run locally

```bash
git clone <your-repository-url>
cd <repository-folder>
flutter pub get
flutter run
```

To build a release APK:

```bash
flutter build apk --release
```

The scanner requires camera permission. Android permission is declared in the app manifest; grant camera access when prompted. A simulator without a camera cannot scan a real QR code.

## Tests and analysis

```bash
flutter analyze
flutter test
```

Widget tests cover authentication flows, patient navigation and forms, and responsive login layouts.

## Project structure

```text
lib/
  app.dart                 App theme and named routes
  main.dart                Application entry point
  controllers/             Form and flow state controllers
  models/                  Patient and authentication data models
  screens/
    auth/                  Login, sign-up, OTP, and password screens
    onboarding/            Onboarding flow
    patients/              Patient and camera setup screens
    splash/                Splash screen
  services/                Demo authentication service
  theme/                   Shared app colors and theme
  widgets/                 Shared visual widgets
assets/
  figma/                   Application illustrations and SVG assets
  fonts/                   Nunito and Poppins font files
test/                      Flutter widget and flow tests
```

## Main dependencies

- [`flutter_svg`](https://pub.dev/packages/flutter_svg) renders SVG illustrations and icons.
- [`mobile_scanner`](https://pub.dev/packages/mobile_scanner) scans QR codes using the device camera.
- [`image_picker`](https://pub.dev/packages/image_picker) selects an optional patient photo from the gallery.
- [`url_launcher`](https://pub.dev/packages/url_launcher) opens the phone dialer with the demo number prefilled.

## Demo behavior

`MockAuthService` simulates authentication and verification with short delays. Patient profiles are held in app memory and are not saved between launches. Replace the demo service with an API implementation and persistent data layer when a backend is available.

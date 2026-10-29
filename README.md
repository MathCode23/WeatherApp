# Weather App

Weather application developed with Flutter. It can be run on **Windows (desktop application)** and on an **Android emulator**.

## Prerequisites

This guide assumes that the following are already installed and configured:

- [VS Code](https://code.visualstudio.com/) with the **Flutter** and **Dart** extensions
- The **Flutter** SDK (and Dart, included with Flutter), added to the `PATH`
- **Android Studio** with the Android SDK and an emulator (AVD) created (for the Android target)
- Windows **developer mode** enabled (required for some plugins)

## 1. Get the project

```powershell
git clone https://devops.telecomste.fr/jullien.mathieu/weather_app.git
cd weather_app
```

Then open the folder in VS Code.

## 2. Install the dependencies

VS Code automatically runs `flutter pub get` when the project is opened. Otherwise, run it in the terminal:

```powershell
flutter pub get
```

## 3. Run the application

We can analyze the code with this command.
```powershell
flutter analyze
```

### From VS Code

1. Click the **device selector** at the bottom right of the window (or `Ctrl + Shift + P` then `Flutter: Select Device`).
2. Choose the target:
   - **Windows (desktop)** for the desktop application;
   - your **Android emulator**.
3. Press `F5` (or **Run > Start Debugging**). To run without debugging: `Ctrl + F5`.

> The first build is long (several minutes).

### From the terminal

List the available devices:

```powershell
flutter devices
```

Then run the application on the desired target:

```powershell
flutter run -d windows           # Windows desktop application
flutter run -d emulator-5554     # Android emulator (replace with the displayed ID)
```

## 4. Build and install the application in release mode (Android)

### Build the APK

At the root of the project:

```powershell
flutter build apk --release
```

The generated file is located here:

```
build\app\outputs\flutter-apk\app-release.apk
```

### Install on a device

1. Connect the phone (USB debugging enabled) or start the emulator.
2. Check that the device is detected:
```powershell
flutter devices
```

3. Install the application:
```powershell
flutter install
```

If several devices are connected, specify the target:

```powershell
flutter install --release -d <device_id>
```

The application then appears in the phone's application list and launches like any other application.

## Project architecture

### Overview

```
weather_app/
├── lib/            # Dart source code (entry point: main.dart)
├── android/        # Native Android project
├── windows/        # Native Windows project
├── test/           # Tests
└── pubspec.yaml    # Dependencies and configuration
```

### `lib/` folder

The code is organized by responsibility: data, models, screens, services and reusable widgets.

```
lib/
├── data/
│   └── demo_data.dart            # Demo data
├── models/
│   ├── forecast.dart             # Weather forecast model
│   ├── place.dart                # Location model (name, latitude, longitude)
│   └── position_gps.dart         # GPS position model (coordinates and date)
├── screens/
│   ├── home_screen.dart          # Main screen: weather cards for the locations
│   ├── search_screen.dart        # Screen for searching a city to add
│   └── settings_screen.dart      # Location management screen (add, delete)
├── services/
│   ├── geocoding_api.dart        # City search (geocoding API)
│   ├── position_gps.dart         # GPS position reading and permission handling
│   ├── storage_places.dart       # Local saving and reading of the locations
│   ├── storage_position.dart     # Local saving and reading of the last GPS position
│   └── weather_api.dart          # Weather API calls
├── widgets/
│   ├── city_list.dart            # List of the cities found by the search
│   ├── error_card.dart           # Reusable error card
│   ├── forecast_card.dart        # Card that loads and displays the forecast of a place
│   ├── localisation_card.dart    # Card displaying a location
│   ├── localisation_list.dart    # List of the locations
│   ├── position_card.dart        # "My position" card (GPS, errors, last position)
│   ├── weather_card.dart         # Card displaying the weather of a location
│   └── weather_list.dart         # List of the weather cards
├── format_temperature.dart       # Utility function for formatting temperatures
├── main.dart                     # Application entry point
└── weather_codes.dart            # Mapping between weather codes, labels and icons
```

| Folder / file | Role |
| ------------- | ---- |
| `main.dart` | Starts the application and configures the theme and the starting screen |
| `models/` | Classes that represent the manipulated data (`Place`, `Forecast`, `PositionGPS`) |
| `screens/` | Full application screens, which assemble the widgets |
| `widgets/` | Reusable interface components, without business logic |
| `services/` | Access to external data sources: network (`weather_api.dart`, `geocoding_api.dart`), GPS sensor (`position_gps.dart`) and local storage (`storage_places.dart`, `storage_position.dart`) |
| `data/` | Static demo data |
| `format_temperature.dart`, `weather_codes.dart` | Shared utilities |
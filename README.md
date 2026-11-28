# Darb – Intercity Bus Booking App

**Darb** is a Flutter-based mobile application prototype designed to simplify intercity bus booking in Egypt. It provides users with a smooth booking experience, allowing them to search for trips, select available seats, enter passenger details, and review their booking summary.

**GitHub Repository:**  
https://github.com/basmalamowfy/darb_booking_app

## Features

- **Trip Search:** Search for trips by departure city, destination, and travel date.
- **Trip Listings:** Display available trips with departure and arrival times, prices, and remaining seats.
- **Interactive Seat Selection:** Select available seats with a maximum of four seats per booking.
- **Passenger Details:** Enter passenger information with form validation.
- **Booking Summary:** Review trip details, passenger information, selected seats, and total price.
- **Booking Confirmation:** Animated confirmation button with a success message.
- **Bilingual Support:** Switch between Arabic and English.
- **RTL/LTR Support:** Support for Arabic right-to-left and English left-to-right layouts.
- **Local JSON Data:** Load trip information from local JSON assets.

## Technologies Used

- Flutter
- Dart
- Easy Localization
- JSON

## Project Structure

```text
lib/
├── models/
├── screens/
├── services/
├── widgets/
├── localization/
└── main.dart

assets/
├── data/
│   ├── trips_demo.json
│   └── trips-json.json
└── translations/
    ├── ar.json
    ├── en.json
    └── app_strings_ar_en-csv.csv
```

## Getting Started

### Prerequisites

- Flutter SDK
- Dart SDK
- Visual Studio Code or Android Studio
- Android Emulator or a physical device

### Installation

1. Clone the repository:

```bash
git clone https://github.com/basmalamowfy/darb_booking_app.git
```

2. Navigate to the project directory:

```bash
cd darb_booking_app
```

3. Install dependencies:

```bash
flutter pub get
```

4. Run the application:

```bash
flutter run
```

## Localization

Darb supports two languages:

- English
- Arabic

Users can switch between languages directly inside the application. The interface supports RTL and LTR layouts using Easy Localization.

## Data Source

Trip information is loaded from local JSON files stored in the `assets/data/` directory.

The current project is a front-end prototype. Booking confirmation is demonstrated locally and does not connect to a live booking backend.

## Validation

Passenger information is validated before proceeding to the booking summary. The application also validates required search inputs and seat selection.

Detailed validation requirements are documented in:

`validation_rules-md.md`

## Future Improvements

- Backend integration.
- Real-time trip availability.
- Secure payment integration.
- Booking management and digital ticket generation.

---

**Project Name:** Darb – Intercity Bus Booking App  
**Framework:** Flutter  
**Platform:** Android / iOS

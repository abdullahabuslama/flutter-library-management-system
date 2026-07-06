# 📚 Library Book Manager

![Flutter](https://img.shields.io/badge/Flutter-Dart-02569B?logo=flutter&logoColor=white)
![Firebase](https://img.shields.io/badge/Backend-Firebase-FFCA28?logo=firebase&logoColor=black)
![License](https://img.shields.io/badge/License-MIT-green.svg)

A simple Flutter + Firebase mobile app for managing a library's book collection. Add books, browse the full collection with a live running total, and view book details — all synced in real time with Cloud Firestore.

## Screenshots

<table>
  <tr>
    <td align="center"><img src="Screenshots/1.png" width="220" alt="Library collection list"/><br/><sub>Library Collection</sub></td>
    <td align="center"><img src="Screenshots/2.png" width="220" alt="Add new book form"/><br/><sub>Add New Book</sub></td>
  </tr>
  <tr>
    <td align="center"><img src="Screenshots/3.png" width="220" alt="Book added confirmation"/><br/><sub>Book Added Successfully</sub></td>
    <td align="center"><img src="Screenshots/4.png" width="220" alt="Book details page"/><br/><sub>Book Details</sub></td>
  </tr>
</table>

## Features

- 📖 Real-time library collection view powered by a Cloud Firestore `snapshots()` stream
- ➕ Add new books with title, code number, author, genre, price and quantity
- ✅ Input validation before writing to Firestore
- 💰 Live running total value of the entire collection
- 🔎 Book details view with cover art
- 🌱 Sample-data seeder utility to quickly populate Firestore with 10 sample books

## Tech stack

- [Flutter](https://flutter.dev/) (Dart)
- [Firebase Core](https://pub.dev/packages/firebase_core)
- [Cloud Firestore](https://pub.dev/packages/cloud_firestore)
- [Firebase Auth](https://pub.dev/packages/firebase_auth) (dependency included, ready for future auth screens)

## Project structure

```
lib/
  Library_Book_Manager/
    main_book.dart          # App entry point
    home_page.dart          # Library collection list + running total
    add_book_page.dart      # Add-book form -> Firestore
    book_details_page.dart  # Book details view
    intializing_code.dart   # One-off utility to seed sample books into Firestore
assets/
  images/                   # App image assets
Screenshots/                # App screenshots used in this README
```

## Getting started

### Prerequisites

- [Flutter SDK](https://docs.flutter.dev/get-started/install) (Dart SDK `^3.6.1`)
- A [Firebase](https://firebase.google.com/) project with **Cloud Firestore** enabled

### 1. Clone the repo

```bash
git clone https://github.com/abdullahabuslama/flutter-library-management-system.git
cd flutter-library-management-system
```

### 2. Generate the platform projects

This repo ships only the Dart source (`lib/`) and assets — the native Android/iOS/etc. project folders aren't included and are generated locally:

```bash
flutter create .
```

### 3. Connect Firebase

Install the FlutterFire CLI and configure the project. This generates files like `lib/firebase_options.dart` and `android/app/google-services.json` — they're already covered by `.gitignore` so your own credentials never get committed:

```bash
dart pub global activate flutterfire_cli
flutterfire configure
```

Enable **Cloud Firestore** in the Firebase console for your project.

### 4. Install dependencies

```bash
flutter pub get
```

### 5. Run the app

```bash
flutter run -t lib/Library_Book_Manager/main_book.dart
```

### (Optional) Seed sample data

To quickly populate Firestore with 10 sample books, temporarily run the seeding entry point instead:

```bash
flutter run -t lib/Library_Book_Manager/intializing_code.dart
```

Tap **Add Sample Books** once, then switch back to running `main_book.dart`.

## License

Licensed under the [MIT License](LICENSE).

## Author

**Abdullah Abuslama**

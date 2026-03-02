# 🌐 Google Offices

A Flutter application that showcases Google office locations around the world, featuring a clean and modern UI with responsive layouts for both mobile and desktop screens.

---

## ✨ Features

- **Office Directory** — Browse 10 Google offices across different regions worldwide
- **Search** — Filter offices by name or address in real time
- **Detail View** — View full office info including address, phone, region, and coordinates
- **Responsive Layout** — ListView on mobile, GridView on wider screens (> 700px)
- **Page Transition** — Smooth slide-up animation when navigating to the detail page
- **Region Color Coding** — Each region (Europe, Asia Pacific, North America, etc.) has a distinct accent color

---

## 🗂️ Project Structure

```
lib/
├── component/
│   ├── detail_body_for_mobile.dart    # Detail layout for mobile screens
│   ├── detail_body_for_wide.dart      # Detail layout for wide screens
│   ├── google_office_card.dart        # List card widget
│   ├── google_office_card_for_grid.dart  # Grid card widget
│   ├── google_office_grid.dart        # GridView wrapper
│   ├── google_office_list.dart        # ListView wrapper
│   └── google_search_bar.dart         # Search input widget
├── model/
│   ├── google_office.dart             # GoogleOffice data model
│   └── google_office_data.dart        # Static list of offices
├── view/
│   ├── home_page.dart                 # Main listing page (StatefulWidget)
│   └── detail_page.dart              # Office detail page (StatelessWidget)
├── app.dart                           # App root widget
└── main.dart                          # Entry point
```

---

## 🎨 Design

- **Color palette** — Google's four brand colors used as region accents
  - 🔵 Europe — `#4285F4`
  - 🔴 Asia Pacific — `#EA4335`
  - 🟢 North America — `#34A853`
  - 🟡 Latin America — `#FBBC05`
- **Typography** — Georgia serif for office names, system font for body
- **Layout** — Flat, minimal UI with subtle borders and no heavy shadows
- **Responsive** — `LayoutBuilder` switches between `ListView` and `GridView` at 700px breakpoint; AppBar and content share the same `maxWidth: 1000` constraint

---

## 🛠️ Tech Stack

- **Flutter** — UI framework
- **Dart** — Programming language
- **Material 3** — Design system

---

## 🚀 Getting Started

### Prerequisites

- [Flutter SDK](https://docs.flutter.dev/get-started/install) ≥ 3.0.0
- Dart ≥ 3.0.0

### Installation

```bash
# Clone the repository
git clone https://github.com/your-username/google-offices.git

# Navigate to the project directory
cd google-offices

# Install dependencies
flutter pub get

# Run the app
flutter run
```

---

## 📦 Build

```bash
# Android APK
flutter build apk --release

# iOS
flutter build ios --release

# Web
flutter build web --release
```

---

## 📄 License

This project is licensed under the MIT License. See the [LICENSE](LICENSE) file for details.

---

> Office data and images sourced from [Google Offices](https://careers.google.com/locations/).

# 📱 FamPay Contextual Cards Container

A **plug-and-play** Flutter widget for rendering dynamic contextual cards from API data.

## 🌟 Features

### ✨ **Plug-and-Play Architecture**

- **No Scaffold dependency** - Can be embedded anywhere in your app
- **Framework agnostic** - Works with or without existing state management
- **Zero configuration** - Works out of the box with sensible defaults
- **Fully customizable** - Override any component to match your app's design

### 🎯 **Card Types Support**

- **HC1** - Small Display Cards with compact layout
- **HC3** - Big Display Cards with slide-out action panels
- **HC5** - Image Cards with dynamic aspect ratios
- **HC6** - Small Arrow Cards with dynamic text/arrow colors
- **HC9** - Dynamic Width Cards with gradient backgrounds

## 📋 Table of Contents

1. [Quick Start](#-quick-start)
2. [Installation](#-installation)
3. [API Documentation](#-api-documentation)
4. [Architecture](#-architecture)
5. [Demo & Downloads](#-demo--downloads)

## 🚀 Quick Start

### Basic Integration

```dart
import 'package:your_app/widgets/plug_play_widget/contextual_cards_widget.dart';

class MyHomePage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('My App')),
      body: Column(
        children: [
          // Your existing widgets
          Text('Welcome to my app!'),

          // 🎉 Contextual Cards - Just add this one widget!
          Expanded(
            child: ContextualCardsWidget(),
          ),
        ],
      ),
    );
  }
}
```

That's it! The widget handles everything else automatically.

## 📦 Installation

### Prerequisites

- Flutter SDK ≥ 3.8.1
- Dart SDK ≥ 3.8.1

### 1. Clone the Repository

```bash
git clone https://github.com/yourusername/fampay_container.git
cd fampay_container
```

### 2. Install Dependencies

```bash
flutter pub get
```

### 3. Run the Demo App

```bash
flutter run
```

### 4. Integration into Your Project

**Copy these files to your project:**

```
lib/
├── widgets/plug_play_widget/
│   └── contextual_cards_widget.dart
├── widgets/
│   ├── card_group_widget.dart
│   ├── card_widget.dart
│   ├── cards/ (all HC1, HC3, HC5, HC6, HC9 widgets)
│   └── formatted_text_widget.dart
├── models/ (all model files)
├── services/ (API and storage services)
├── constants/ (colors, dimensions, text styles)
└── utils/ (helper utilities)
```

**Add dependencies to your pubspec.yaml:**

```yaml
dependencies:
  get: ^4.7.2
  http: ^1.2.2
  shared_preferences: ^2.3.2
  url_launcher: ^6.3.1
```

## 📚 API Documentation

### ContextualCardsWidget Parameters

| Parameter         | Type                                     | Default | Description                                    |
| ----------------- | ---------------------------------------- | ------- | ---------------------------------------------- |
| `apiUrl`          | `String?`                                | `null`  | Custom API endpoint (uses default if null)     |
| `controller`      | `ContextualCardsController?`             | `null`  | Existing controller (creates internal if null) |
| `loadingWidget`   | `Widget?`                                | `null`  | Custom loading indicator                       |
| `errorBuilder`    | `Widget Function(String, VoidCallback)?` | `null`  | Custom error widget builder                    |
| `emptyWidget`     | `Widget?`                                | `null`  | Custom empty state widget                      |
| `enableRefresh`   | `bool`                                   | `true`  | Show pull-to-refresh functionality             |
| `backgroundColor` | `Color?`                                 | `null`  | Background color for widget                    |
| `padding`         | `EdgeInsetsGeometry?`                    | `null`  | Padding around widget                          |
| `height`          | `double?`                                | `null`  | Height constraint (unconstrained if null)      |
| `scrollPhysics`   | `ScrollPhysics?`                         | `null`  | Custom scroll physics                          |

### Card Types

| Type    | Description        | Features                                      |
| ------- | ------------------ | --------------------------------------------- |
| **HC1** | Small Display Card | Compact layout, fixed 64px height             |
| **HC3** | Big Display Card   | Large format, slide-out actions, 600px height |
| **HC5** | Image Card         | Dynamic aspect ratio, background images       |
| **HC6** | Small Arrow Card   | Compact with arrow, auto text/arrow colors    |
| **HC9** | Dynamic Width Card | Variable width, gradient backgrounds          |

## 🏗️ Architecture

### High-Level Structure

```
┌─────────────────────────────────────────┐
│           Your Flutter App               │
├─────────────────────────────────────────┤
│        ContextualCardsWidget            │ ← Plug-and-play entry point
├─────────────────────────────────────────┤
│  CardGroupWidget → CardWidget → HC*     │ ← Card rendering layer
├─────────────────────────────────────────┤
│  ContextualCardsController + Services    │ ← Business logic layer
├─────────────────────────────────────────┤
│         Models + Constants              │ ← Data layer
└─────────────────────────────────────────┘
```

### Key Components

1. **ContextualCardsWidget** - Main entry point, handles state management
2. **CardGroupWidget** - Manages card groups, scrolling, and layout
3. **CardWidget** - Factory for creating different card types
4. **HC1/HC3/HC5/HC6/HC9CardWidget** - Individual card implementations
5. **FormattedTextWidget** - Handles API-driven text styling
6. **Services Layer** - API calls, storage, business logic

### State Management

- **GetX** for internal state (transparent to host app)
- **Self-contained** - No external dependencies required
- **Optional controller** - Use your own or let widget create internal one

## 📱 Demo & Downloads

### 🤖 Android APK

- **Release APK**: [Download release-apk](./releases/app-release.apk)

### 🍎 iOS Recordings

- **iPhone Demo**: [Watch iOS screen recording](./recordings/ios_fampay_assignment.mp4)

## Note

- In the mock API data I was testing with, some cards like HC1 and HC6 had `formatted_title` and `formatted_description` containing `entities`, but the `text` field inside only showed a whitespace instead of `{}`. I’m assuming that in the different API responses, those cards will return a proper text field with `{}`.

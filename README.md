# Calculator

A simple, dark-themed calculator app built with Flutter.

## Features

- **Basic Arithmetic**: Addition (`+`), subtraction (`-`), multiplication (`*`), and division (`/`)
- **Decimal Support**: Input floating-point numbers with `.`
- **Clear Function**: Reset the current input, stored value, and active operator with `clear`
- **Responsive Circular Keypad**: Dark UI with circular buttons sized relative to screen width

## Tech Stack

- **Flutter** (Dart SDK `^3.14.3`)
- **material_ui** (`^1.1.0`)

## Getting Started

### Prerequisites

- [Flutter SDK](https://docs.flutter.dev/get-started/install) installed and configured
- An emulator, simulator, connected device, or web browser

### Installation

1. Clone the repository:
   ```bash
   git clone https://github.com/shiyam27x/calculator.git
   cd calculator
   ```

2. Install dependencies:
   ```bash
   flutter pub get
   ```

3. Run the app:
   ```bash
   flutter run
   ```

## Project Structure

```text
calculator/
├── android/          # Android platform files
├── ios/              # iOS platform files
├── web/              # Web platform files
├── lib/
│   └── main.dart     # App entry point and calculator UI/logic
├── pubspec.yaml      # Project dependencies and metadata
└── README.md
```

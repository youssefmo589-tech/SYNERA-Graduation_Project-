# Synera

Synera is a Flutter mobile app prototype for a personalized finance experience. It presents a sample
financial dashboard, spending analysis, financial health information, insights, and illustrative
loan recommendations in a branded interface.

> **Project status:** This is a UI prototype. The financial figures, charts, profile information,
> and loan matches are hard-coded examples. The app does not connect to banks or calculate
> recommendations from user data.

## Features

- Animated, branded splash screen that routes to the login screen after four seconds.
- Login form UI with local email and password validators, password visibility toggle, and
  Google/Apple buttons. The current Log in action opens the main app without validating the form or
  authenticating; social sign-in buttons have no actions.
- Home dashboard with illustrative income, savings, debt-to-income, financial health, insight, and
  loan summary cards.
- Financial analysis screen with sample spending totals, category breakdown, and charts.
- Financial health and insights screens with static informational content.
- Loan recommendations screen with sample offers for CIB, Banque Misr, NBE, and Banque du Caire.
  Bank tabs update their selected appearance; the displayed offers remain the same.
- Bottom navigation between Home, Analysis, Health, and Insights, plus navigation from Home to loan
  recommendations.
- Dark theme, custom reusable widgets, bundled SVG icons, images, and Manrope/Poppins fonts.

## Technologies & Packages

- **Flutter / Dart** — UI framework; Dart SDK constraint is `^3.12.2`.
- **Material** and **Cupertino** widgets — Flutter UI components.
- **`flutter_svg`** — SVG asset rendering.
- **`fl_chart`** — charts used on the financial analysis screen.
- **`flutter_bounceable`** — tap animation on the loan recommendations action.
- **`flutter_test`** — Flutter test support; the included test is still the generated counter
  example and does not match the app.
- **`build_runner`**, **`flutter_gen_runner`** — asset/font code generation tooling.
- **`flutter_lints`** — Dart/Flutter lint rules.
- **`flutter_launcher_icons`**, **`flutter_native_splash`** — launcher icon and native splash
  configuration.

## Architecture & Project Structure

The source is organized by app feature and presentation screen, with shared widgets and core
routing, theme, and generated asset accessors. Widget-local state is managed with Flutter
`StatefulWidget` and `setState`; the project has no app-wide state management, domain/data layers,
or repository/service layer.

```text
.
├── android/                         # Android project and Gradle configuration
├── ios/                             # iOS Xcode project and assets
├── assets/
│   ├── fonts/                       # Manrope and Poppins font files
│   ├── icons/                       # SVG interface icons
│   └── images/                      # Branding, backgrounds, and bank imagery
├── lib/
│   ├── Custome_Widgets/             # Shared presentation widgets
│   ├── Features/
│   │   ├── LayoutView/presentation/ # Main navigation and finance screens
│   │   └── SignIn/presentation/     # Login screen
│   ├── core/
│   │   ├── AppRoutes/               # Named route definitions and routing
│   │   ├── SplashScreen/            # Animated splash screen
│   │   ├── Theme/                   # App theme and color palette
│   │   └── gen/                     # Generated asset/font accessors
│   └── main.dart                    # App entry point
├── test/                            # Widget test scaffold
└── pubspec.yaml                     # SDK, dependencies, assets, and fonts
```

## Screens & App Flow

1. `main.dart` starts a `MaterialApp` with named route generation and the app theme.
2. The initial route opens `SplashScreen`; its four-second animation then replaces the route stack
   with `LoginScreen`.
3. The Log in button replaces the route stack with `LayoutView`. This navigation currently does not
   depend on the entered credentials.
4. `LayoutView` uses a bottom navigation bar to switch locally between Home, Analysis, Health, and
   Insights.
5. The Home screen can open `LoanRecommendationPage`; its Back control returns to the previous
   screen.

The dashboard, chart categories, health score, insights, and loan offers are embedded as display
content in the Dart screens. They are not populated from a data service.

## APIs & Backend Integration

No API client, Firebase integration, database, backend service, bank connection, or remote
authentication is present in the declared packages or app source. The email and password validators
are local form helpers; the current login handler does not invoke form validation or verify
credentials. Google and Apple controls are visual only. Bank connection text and logos are prototype
content, not evidence of a live connection.

## Installation & Setup

1. Install Flutter with a Dart SDK compatible with the `^3.12.2` constraint in `pubspec.yaml`.
2. Configure an Android or iOS development environment. Android requires the Android SDK and
   toolchain; iOS builds require macOS and Xcode.
3. From the repository root, fetch the project dependencies:

   ```bash
   flutter pub get
   ```

No API keys, service credentials, or environment variables are required by the current app source.

## How to Run

Start an emulator/simulator or connect a device, then run:

```bash
flutter devices
flutter run
```

## Project Status

The repository contains Android and iOS project scaffolding and a functional set of prototype
screens. Financial content is illustrative and static; authentication, social sign-in, bank
connectivity, and backend data flows are not implemented. The existing `test/widget_test.dart` is
the default counter-app test scaffold and does not currently test Synera behavior. No app
screenshots are included in the repository.

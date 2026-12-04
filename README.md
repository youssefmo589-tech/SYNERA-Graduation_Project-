# Synera

Synera is a Flutter mobile application prototype for a personalized finance experience. The current
codebase presents a branded splash screen, a login interface, and a sample financial dashboard with
navigation to Analysis, Health, and Insights sections.

> **Current status:** The app is a front-end prototype. Dashboard figures and recommendations are
> hard-coded illustrative content. There is no connected financial data, backend, or working
> authentication flow.

## Purpose

The project explores how a user might view a financial profile, savings and debt indicators, a
financial health summary, and a loan recommendation in one interface. It provides a UI foundation;
it does not currently calculate those values or connect to financial institutions.

## Key Features

- Branded splash screen with a four-second progress animation, followed by the login screen.
- Login form interface with email-format and password-strength validation helpers.
- Password visibility toggle.
- Sample dashboard with income, savings, debt-to-income, health summary, insight copy, and loan
  recommendation cards.
- Four-item bottom navigation for Home, Analysis, Health, and Insights.
- Custom visual styling, SVG icons, image assets, and Manrope/Poppins fonts.

The login button currently navigates to the dashboard directly; form submission is not wired to an
authentication service. Google and Apple buttons are visual controls without implemented actions.
Analysis, Health, and Insights currently display placeholder screens.

## Screens and Modules

| Screen/module  | Current implementation                                                                                                                                                         |
|----------------|--------------------------------------------------------------------------------------------------------------------------------------------------------------------------------|
| Splash         | Brand assets and animated progress indicator; routes to Login when the animation completes.                                                                                    |
| Login          | Email/password fields, local validators, password visibility toggle, and decorative Google/Apple options. Login navigation currently skips form validation and authentication. |
| Home           | Static sample financial dashboard, including EGP figures, health summary, savings insight, loan card, and bank logos.                                                          |
| Analysis       | Placeholder screen.                                                                                                                                                            |
| Health         | Placeholder screen.                                                                                                                                                            |
| Insights       | Placeholder screen.                                                                                                                                                            |
| Shared widgets | Reusable title, text-field, button, bank-logo, and information-card widgets.                                                                                                   |

## Technologies and Packages

- **Flutter / Dart** - cross-platform application UI. The Dart SDK constraint in `pubspec.yaml` is
  `^3.12.2`.
- **Material** and **Cupertino** widgets - Flutter UI foundation and Cupertino icon package.
- **`flutter_svg`** - rendering bundled SVG icons.
- **`flutter_test`** - Flutter widget-testing support.
- **FlutterGen (`flutter_gen_runner`)** - generated Dart accessors for assets and fonts.
- **`build_runner`** - code-generation tooling.
- **`flutter_lints`** - analyzer lint rules.
- **`flutter_launcher_icons`** and **`flutter_native_splash`** - configured launcher icon and native
  splash asset generation.

The latter packages are development/build tooling, not application services. No Bloc, Cubit,
Provider, Riverpod, HTTP client, Firebase, or database package is declared.

## Architecture and State

The app uses a small feature-oriented folder layout, with shared presentation components and core
routing/theme files. It does not currently have domain/data layers such as models, repositories,
services, or data sources.

State is local to widgets using Flutter's `StatefulWidget`, `setState`, a `TextEditingController`,
and an `AnimationController`. `LayoutView` stores the selected tab index; the splash screen manages
its animation; the login screen manages password visibility and form fields. There is no app-wide
state-management solution.

### Navigation and data flow

`main.dart` creates a `MaterialApp` using `AppConfig.onGenerativeRoute` and `AppRouteName`. The
initial named route shows the splash screen, which replaces the route stack with Login after four
seconds. Login's current button handler replaces the route stack with `LayoutView`. Within that
view, tapping a bottom-navigation item updates a local index and displays one of four screen
widgets.

Dashboard data is embedded as literal strings and lists in `HomeScreen`; no network or local storage
data flow exists.

## Backend, APIs, and Authentication

No backend, API integration, database, Firebase service, or bank connectivity is implemented in the
inspected source. Bank names/logos and connected-bank wording are part of the prototype UI only.

The login screen performs local format/strength checks through form validators, but the button
handler does not call form validation or authenticate credentials. Google and Apple sign-in controls
have empty handlers. There is no user session, authorization, or credential persistence.

## UI and Assets

The shared theme uses a dark background and Manrope as the default font. The UI defines a dark
navy/purple palette, gradients, translucent/glass-style panels, and bundled imagery. Manrope (
regular, medium, semibold, bold) and Poppins (regular) font files are declared in `pubspec.yaml`.
Image and SVG assets are stored under `assets/images/` and `assets/icons/`; FlutterGen output is
under `lib/core/gen/`.

## Project Structure

```text
.
|-- android/                         # Android app and Gradle configuration
|-- assets/
|   |-- fonts/                       # Manrope and Poppins font files
|   |-- icons/                       # SVG icons
|   `-- images/                      # Branding, dashboard, and bank imagery
|-- ios/                             # iOS app, Xcode project, and asset catalogs
|-- lib/
|   |-- Custome_Widgets/             # Shared presentation widgets
|   |-- Features/
|   |   |-- LayoutView/presentation/ # Main tab shell and Home/Analysis/Health/Insights
|   |   `-- SignIn/presentation/     # Login screen
|   |-- core/
|   |   |-- AppRoutes/               # Route names and route generation
|   |   |-- SplashScreen/            # Animated splash screen
|   |   |-- Theme/                   # App colors and theme
|   |   `-- gen/                     # Generated asset/font accessors
|   `-- main.dart                    # Application entry point
|-- test/                            # Widget test scaffold
|-- pubspec.yaml                     # SDK constraint, dependencies, assets, fonts
`-- README.md
```

## Requirements and Setup

Install the Flutter SDK with Dart `^3.12.2` support and configure at least one Android or iOS
development target using the official Flutter platform setup instructions. From the repository root,
fetch the declared packages:

```bash
flutter pub get
```

If the Flutter SDK is not already available on your `PATH`, use its full executable path instead.
Android builds also require the Android SDK/toolchain; iOS builds require macOS and Xcode.

## Run the App

Connect a simulator/emulator or device, then run:

```bash
flutter devices
flutter run
```

The platform folders contain Android and iOS project scaffolding. No service credentials or
environment variables are required by the current Dart source.

## Tests

A default Flutter widget-test scaffold exists at `test/widget_test.dart`. It still contains the
generated counter-app smoke test, while the current application does not render that counter. Treat
it as an unadapted scaffold rather than coverage of Synera's screens.

## Screenshots

No application screenshots are included in the repository.

## Potential Next Steps

- Connect the login form to an authentication flow and implement the advertised social sign-in
  actions.
- Replace illustrative dashboard values with a defined data source and clearly handled loading/error
  states.
- Implement the Analysis, Health, and Insights destinations.
- Replace the placeholder widget test with tests for the current navigation and screen behavior.

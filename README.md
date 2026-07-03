# MF Browser

A Flutter app for browsing and exploring Indian mutual fund schemes using the [mfapi.in](https://mfapi.in) public API.

---

## Features

- **Login** — mock authentication (any email + password with 6+ characters)
- **Scheme list** — paginated list of mutual fund schemes, 20 at a time via server-side `limit`/`offset`
- **Search** — real-time filtering with automatic load-more when results are sparse
- **Scheme detail** — NAV history and fund metadata for any selected scheme
- **Secure session** — auth token stored in device secure storage; session persists across restarts

---

## Tech Stack

| Layer | Library |
|---|---|
| State management | `flutter_bloc` + `equatable` |
| Networking | `dio` |
| Navigation | `go_router` |
| Dependency injection | `get_it` |
| Secure storage | `flutter_secure_storage` |
| UI shimmer | `shimmer` |
| Code generation | `freezed` + `json_serializable` |

---

## Architecture

Clean Architecture with feature-based folder structure:

```
lib/
├── core/
│   ├── constants/       # App-wide constants (base URL, page size, etc.)
│   ├── di/              # GetIt dependency injection setup
│   ├── errors/          # Failures and exceptions
│   ├── network/         # Dio client and interceptors
│   ├── storage/         # Secure storage service
│   ├── theme/           # App colors and theme data
│   ├── utils/           # Validators and helpers
│   └── widgets/         # Shared widgets (error, loading)
├── features/
│   ├── auth/
│   │   ├── data/        # Local datasource, repository impl
│   │   ├── domain/      # Entities, repository interface, use cases
│   │   └── presentation/# AuthBloc, login page and form
│   └── schemes/
│       ├── data/        # Remote datasource (mfapi.in), DTOs, mappers
│       ├── domain/      # Entities, repository interface, use cases
│       └── presentation/# SchemeListBloc, SchemeDetailBloc, pages, widgets
└── routes/              # GoRouter configuration
```

---

## API

All data comes from the free [mfapi.in](https://api.mfapi.in) API.

| Endpoint | Description |
|---|---|
| `GET /mf?limit=20&offset=0` | Paginated list of all schemes |
| `GET /mf/{schemeCode}` | NAV history and details for a scheme |

---

## Running Locally

**Prerequisites**
- Flutter SDK `^3.11.5` — [install guide](https://docs.flutter.dev/get-started/install)
- Dart SDK (bundled with Flutter)
- A connected device or running emulator/simulator

```bash
# 1. Clone the repo
git clone git@github.com:krsonu12/mfb_app.git
cd mfb_app

# 2. Install dependencies
flutter pub get

# 3. Generate freezed / json_serializable code
dart run build_runner build --delete-conflicting-outputs

# 4. Run on your target device
flutter run
```

To list available devices first:
```bash
flutter devices
flutter run -d <device-id>
```

To build a release APK:
```bash
flutter build apk --release
```

---


## Login Credentials

This app uses mock authentication — no real backend.

- **Email:** any valid email address
- **Password:** any password with 6 or more characters

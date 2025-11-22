# PhiX

[![Version](https://img.shields.io/badge/version-1.0.0-blue.svg)](#)
[![Flutter](https://img.shields.io/badge/Flutter-%3E%3D3.10-blue?logo=flutter)](#)

PhiX is a lightweight Flutter app that displays cryptocurrency market data
fetched from the Coinlore public API. It provides a searchable, refreshable
list of coins and a compact UI scaffold with multiple pages (Home, Trade,
Growth, Card) ready to be extended.

**Key points**
- Language: Dart / Flutter
- Minimum SDK: Dart >= 3.10 (see `pubspec.yaml`)
- Primary dependency: `http` for API requests

## Why PhiX is useful

- Small, focused example of a Flutter production-like UI (bottom navigation,
	lists, search, refresh patterns).
- Demonstrates fetching and parsing JSON from an external REST API.
- Multi-platform scaffold — the repo contains targets for Android, iOS, web,
	Windows, macOS and Linux.

## Features

- Fetches crypto tickers from Coinlore (`https://api.coinlore.net/api/tickers/`).
- Search/filter list locally.
- Pull-to-refresh and manual refresh action.
- Multiple pages wired into a bottom navigation bar.

## Quick start (for developers)

Prerequisites
- Install Flutter (stable channel) and add it to your PATH: https://flutter.dev/docs/get-started/install
- A platform target (device/emulator) or use the web (`chrome`) target.

Clone and run

```powershell
git clone https://github.com/Mhmdnail/PhiX.git
cd PhiX
flutter pub get
flutter run -d chrome    # runs on web
flutter run -d windows   # runs on Windows (if available)
```

Build release artifacts

```powershell
flutter build apk        # Android
flutter build ios        # iOS (macOS host required)
flutter build web        # Web
```

Run tests

```powershell
flutter test
```

Notes
- The app reads live data — ensure the machine has network access.
- API: see `lib/services/api_service.dart` for request details and parsing.

## Project layout (relevant files)

- `lib/main.dart` — app entry and bottom navigation scaffold
- `lib/pages/` — UI pages (`home_page.dart`, `trade_page.dart`, `growth_page.dart`, `card_page.dart`)
- `lib/services/api_service.dart` — HTTP client and JSON parsing
- `lib/models/crypto.dart` — typed model for crypto data
- `lib/widgets/` — reusable widgets (e.g., `crypto_tile.dart`)
- `test/` — widget tests (example)

## Contributing & getting help

If you need help or want to contribute:

- Open an issue or pull request on GitHub: https://github.com/Mhmdnail/PhiX/issues
- For code contributions, keep changes small and focused; include a brief
	description and screenshots (if UI-related).

Suggested workflow

```text
fork -> feature branch -> open PR -> request review
```

If you intend to contribute regularly, consider adding a `CONTRIBUTING.md`
file with project-specific guidelines.

## Maintainers

- Maintainer: Mhmdnail (repository owner)

## Notes & next steps

- This README is intentionally concise and developer-focused. For API
	reference, platform-specific build notes, or detailed contribution
	guidelines, add `docs/` or `CONTRIBUTING.md` files in the repository.

---

Happy hacking — open a PR or issue if you'd like help extending PhiX!

<div align="center">

<img src="assets/icons/omni_notes.png" alt="Omni Notes logo" width="120">

# Omni Notes

**Notes, to-do lists and reminders, kept simple.**

[![License: MIT](https://img.shields.io/badge/License-MIT-blue.svg)](LICENSE)
[![Built with Flutter](https://img.shields.io/badge/Built%20with-Flutter-02569B?logo=flutter&logoColor=white)](https://flutter.dev)

[Website](https://nexina.github.io/omni/) · [Report a bug](https://github.com/nexina/omni-notes/issues) · [Contribute](CONTRIBUTING.md)

<img src="docs/screenshots/preview.png" alt="Omni Notes screenshots" width="800">

</div>

## Features

- **Notes, tasks and reminders** side by side on desktop, in tabs on phones
- **Search** each list
- **Reminders** as system notifications
- **Your own background image**

On Linux, reminders only fire while the app is running; missed ones show at the next start.

## Getting started

### Prerequisites

- [Flutter](https://docs.flutter.dev/get-started/install) 3.44 or newer
- On Debian/Ubuntu, for the Linux desktop build:

  ```bash
  sudo apt install clang cmake ninja-build pkg-config libgtk-3-dev liblzma-dev
  ```

### Run from source

```bash
git clone https://github.com/nexina/omni-notes.git
cd omni-notes
flutter pub get
flutter run -d linux      # or: -d windows, or an Android device ID
```

To publish to the Microsoft Store, Google Play, Flathub or the Snap Store, see [docs/PACKAGING.md](docs/PACKAGING.md).

## Project structure

```
lib/
├── core/            # config, routing, dependency injection, services, utilities
└── features/
    ├── main/        # home screen
    ├── notes/       # each feature has data/, domain/ and presentation/
    ├── todolist/
    ├── reminder/
    ├── settings/
    └── common/      # shared widgets
```

State is managed with [flutter_bloc](https://pub.dev/packages/flutter_bloc), navigation with [go_router](https://pub.dev/packages/go_router) and dependencies with [get_it](https://pub.dev/packages/get_it).

## License

Omni Notes is released under the [MIT License](LICENSE). Third-party packages and bundled fonts keep their own licenses.

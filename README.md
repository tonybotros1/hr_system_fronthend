# HR System

Company-based HR application built with Flutter and GetX. The project keeps UI,
state, and data separated into `Screens`, `Controllers`, and `Models`; reusable
controls belong in `Widgets`.

## Run

The local defaults are `127.0.0.1:8000` for web/iOS/macOS and `10.0.2.2:8000`
for the Android emulator.

```bash
flutter run -d chrome --web-port=3000
```

For a physical device or hosted API, provide the backend address without a
trailing slash:

```bash
flutter run --dart-define=BACKEND_URL=http://192.168.1.20:8000
```

Login stores the refresh token in secure storage. The access token, company,
user, roles, permissions, and session ID are managed by `SessionService`.

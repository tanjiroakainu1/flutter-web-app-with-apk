# Food Ordering Hermana

Mobile app with **Admin** login and **Customer** registration/login. All prices are in **Philippine Peso (PHP, ₱)**. Admin manages menu and orders; customers browse menu and place orders.

**App / APK name:** The Android app is labeled **Food Ordering** (installer name).

**Login (unified)**  
One login form for all roles. Enter email and password, then tap **Login**. The app routes by credentials:
- **Superadmin:** `superadmin@gmail.com` / `superadmin123` → Superadmin home (same as admin: Manage Menu, View Orders)
- **Admin:** `admin@gmail.com` / `admin123` → Admin home
- **Customer:** Any registered customer email/password → Customer home  
New customers use **Register as Customer** first, then login with the same form.

**Admin menu:** Add, edit, delete items. Each item has name, description, price, category, and **Available** / **Not available** only (no quantity, no photos). Customers see only available items.

**Chat:** Admin and Superadmin only. Shared conversation between the two roles (no customer access).

## Verify project (analyze, test, build)

Run these before committing or releasing:

```bash
flutter clean
flutter pub get
flutter analyze
flutter test
flutter build apk --release
```

You should see **No issues found!** and **All tests passed!**  
Use the **release APK** for installation (smaller and suitable for distribution):

- **Release APK:** `build/app/outputs/flutter-apk/app-release.apk` ← use this to install
- **Debug APK:** `build/app/outputs/flutter-apk/app-debug.apk` (for testing only)

## Run the app

```bash
flutter run
```

## Build APK (Android)

### Option 1: Command line

```bash
# Prefer release APK for installing on device (avoids package conflicts)
flutter build apk --release

# Debug APK (for testing only)
flutter build apk --debug
```

APK output (created only after a successful build):

| Type    | Path                                              |
|--------|----------------------------------------------------|
| Debug  | `build/app/outputs/flutter-apk/app-debug.apk`     |
| Release| `build/app/outputs/flutter-apk/app-release.apk`   |

### Option 2: Build script

```bash
./build_apk.sh        # debug APK
./build_apk.sh release # release APK
```

The script tries to fix an invalid `JAVA_HOME` (e.g. points to a missing JDK path) so Gradle can run.

### If build fails: JAVA_HOME

If you see:

`ERROR: JAVA_HOME is set to an invalid directory`

then set a valid JDK 17+ path before building:

**macOS (using system JDK):**

```bash
export JAVA_HOME=$(/usr/libexec/java_home -v 17)
# or for JDK 25:
export JAVA_HOME=$(/usr/libexec/java_home -v 25)
flutter build apk --debug
```

To make it permanent, add the `export` line to `~/.zshrc` or `~/.bash_profile`.

**Windows:** Set `JAVA_HOME` in System Environment Variables to your JDK install folder (e.g. `C:\Program Files\Java\jdk-17`).

### If install fails: package conflict

If you see **"App not installed"** or **"Package conflict"** when installing the APK:

1. **Uninstall the existing app** (Food Ordering) from the device first, then install the new APK.
2. Use the **release** APK: `flutter build apk --release` and install `app-release.apk` (not the debug one).
3. Version was bumped (1.0.0+2); a clean install after uninstall should work.

**Note:** This project uses Gradle 9.1.0 (via `android/gradle/wrapper/gradle-wrapper.properties`) for compatibility with Java 25. If `JAVA_HOME` points to an invalid path, the Android `gradlew` script falls back to `java` from your PATH.

## Project structure

```
lib/
├── main.dart                 # App entry (Food Ordering Hermana)
├── auth/                     # Login, customer registration
├── core/                     # Shared models, theme, services, auth
├── superadmin/               # Superadmin: home, menu, orders, edit item, chat (own screens)
├── admin/                    # Admin: menu CRUD, orders, chat
└── customer/                 # Customer: menu, cart, checkout, order history
```

## Getting started with Flutter

- [Flutter docs](https://docs.flutter.dev/)
- [Lab: Write your first Flutter app](https://docs.flutter.dev/get-started/codelab)

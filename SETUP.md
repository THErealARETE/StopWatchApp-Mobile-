# Stopwatch App - Setup Guide

## ✅ What's Already Configured

Your `~/.zshrc` has been updated with global paths for mobile development:

- **Flutter** – via Homebrew at `/opt/homebrew/bin`
- **Android Studio** – `studio` command opens the app from any terminal
- **Android SDK** – `ANDROID_HOME`, `adb`, `emulator`, `platform-tools`, `build-tools`
- **Java** – `JAVA_HOME` points to Android Studio's bundled JDK

**Apply the changes:** Open a new terminal or run:
```bash
source ~/.zshrc
```

---

## One-Time: Android SDK Command-line Tools

Flutter reported that the cmdline-tools component is missing. Install it:

1. Open **Android Studio** (run `studio` in terminal or open from Applications)
2. Go to **Settings/Preferences** → **Languages & Frameworks** → **Android SDK**
3. Open the **SDK Tools** tab
4. Enable **Android SDK Command-line Tools (latest)**
5. Click **Apply** to install

Then accept licenses:
```bash
flutter doctor --android-licenses
```
Type `y` to accept each license.

---

## Run the Stopwatch App

### On Android Emulator
```bash
# Start the emulator
flutter emulators --launch Medium_Phone_API_36.1

# In another terminal, run the app
cd /Users/benjamin.amuzu/Documents/GitHub/stopwatch_app
flutter run
```

### On macOS Desktop
```bash
cd /Users/benjamin.amuzu/Documents/GitHub/stopwatch_app
flutter run -d macos
```

### Open Project in Android Studio
```bash
studio /Users/benjamin.amuzu/Documents/GitHub/stopwatch_app
```

---

## Verify Setup

```bash
flutter --version
flutter doctor -v
studio   # Opens Android Studio
adb devices   # Lists connected Android devices
```

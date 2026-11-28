# VermiRate Calculator
# Development Environment Setup and Verification

## 1. Introduction

This document describes the software installation, configuration, and verification procedures used to develop the VermiRate Calculator Android application.

The development environment uses Windows, Flutter, Dart, Android Studio, Android SDK, Visual Studio Code, and Git.

## 2. System Requirements

| Component | Purpose |
|---|---|
| Windows 11 | Operating system |
| Visual Studio Code | Code editor |
| Flutter SDK | Mobile application framework |
| Dart SDK | Programming language |
| Android Studio | Android development tools |
| Android SDK | Android compilation |
| Android NDK | Native Android development |
| Git | Version control |
| Python | Supporting calculations and documentation |

## 3. Software Installation and Verification

### 3.1 Git Installation

Open the VS Code terminal.

Select Terminal → New Terminal.

**Code cell 1:**

```powershell
git --version
```

Expected verification: Git version information.

### 3.2 Visual Studio Code Verification

**Code cell 2:**

```powershell
code --version
```

Expected verification: VS Code version, commit identifier, and architecture.

### 3.3 Python Verification

**Code cell 3:**

```powershell
python --version
```

Expected verification: Python version information.

### 3.4 Conda Verification

**Code cell 4:**

```powershell
conda --version
```

Expected verification: Conda version information.

### 3.5 Flutter SDK Installation and Verification

Flutter SDK was installed in:

```text
C:\src\flutter
```

**Code cell 5:**

```powershell
flutter --version
```

**Code cell 6:**

```powershell
dart --version
```

Expected verification: Flutter and Dart version information.

### 3.6 Android Studio Installation

Android Studio was installed to provide Android development tools.

The Android SDK location is:

```text
C:\Users\hp\AppData\Local\Android\sdk
```

Required components:

- Android SDK Platform
- Android SDK Build-Tools
- Android SDK Command-line Tools
- Android SDK Platform-Tools
- Android NDK

### 3.7 Android SDK Verification

**Code cell 7:**

```powershell
flutter doctor
```

Check that the Android toolchain is recognized.

### 3.8 Java Development Kit Verification

Android Studio provides its bundled Java runtime.

**Code cell 8:**

```powershell
& "$env:JAVA_HOME\bin\java.exe" -version
```

Expected verification: OpenJDK version information.

### 3.9 Android NDK Verification

**Code cell 9:**

```powershell
Test-Path "$env:LOCALAPPDATA\Android\Sdk\ndk\28.2.13676358"
```

Expected output:

```text
True
```

### 3.10 Android Device Connection

Connect an Android phone using a USB cable and enable USB debugging.

**Code cell 10:**

```powershell
flutter devices
```

Verify that the Android phone is listed.

Additional ADB verification:

```powershell
adb devices
```

Expected status:

```text
device
```

## 4. Flutter Project Configuration

Navigate to the project directory:

```powershell
cd C:\Users\hp\vermirate_calculator
```

Download dependencies:

```powershell
flutter pub get
```

Analyze the application:

```powershell
flutter analyze
```

Run automated tests:

```powershell
flutter test
```

## 5. Android APK Generation

Generate the release APK:

```powershell
flutter build apk --release
```

Expected output:

```text
build\app\outputs\flutter-apk\app-release.apk
```

## 6. APK Installation

Install the release application on a connected Android device:

```powershell
adb install -r build\app\outputs\flutter-apk\app-release.apk
```

Expected output:

```text
Performing Streamed Install
Success
```

## 7. Development Environment Status

The following installations and checks have been completed:

| Component | Status |
|---|---|
| Git | Verified |
| Visual Studio Code | Verified |
| Python | Verified |
| Conda | Verified |
| Flutter | Verified |
| Dart | Verified |
| Android Studio | Installed |
| Android SDK | Verified |
| Android NDK | Verified |
| Android device | Connected |
| Flutter automated tests | Passed |
| APK generation | Successful |
| APK installation | Successful |

## 8. Conclusion

The development environment was configured successfully for Android application development using Flutter.

The VermiRate Calculator release APK was generated and installed on a physical Android device.

The project is ready for further testing, documentation, version control, and GitHub publication.
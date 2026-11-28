# VermiRate Calculator

**A Flutter-Based Mobile Application for Calculating Vermicompost Application Rates Based on Nitrogen Requirements**

## 1. Project Overview

VermiRate Calculator is an Android mobile application developed using Flutter and Dart. It helps users determine the appropriate quantity of vermicompost required to meet a target nitrogen application rate.

The application considers the moisture content of vermicompost, its nitrogen concentration on a dry-matter basis, the target nitrogen application rate, and the experimental plot area.

## 2. Project Objectives

- Calculate vermicompost dry matter content.
- Determine the fresh vermicompost application rate.
- Convert nitrogen requirements into vermicompost requirements.
- Calculate the quantity of fresh vermicompost required for a specified plot area.
- Provide a simple mobile tool for agricultural research and field experiments.

## 3. Application Inputs

1. Fresh sample and bag weight (g)
2. Oven-dry sample and bag weight (g)
3. Nitrogen concentration (%)
4. Target nitrogen application (kg N/ha)
5. Plot area (m²)

## 4. Application Outputs

- Fresh vermicompost required per plot (kg).
- Fresh vermicompost required per hectare (tonnes/ha).

## 5. Calculation Method

Nitrogen concentration is expressed on a dry-matter basis.

Dry matter fraction:

\[
DMF = \frac{W_{dry}}{W_{fresh}}
\]

Required dry vermicompost:

\[
V_{dry} = \frac{N_{target}}{N_{concentration}/100}
\]

Required fresh vermicompost:

\[
V_{fresh} = \frac{V_{dry}}{DMF}
\]

Fresh vermicompost per hectare:

\[
V_{ha} = \frac{V_{fresh}}{1000}
\]

Fresh vermicompost per plot:

\[
V_{plot} = V_{fresh}\times\frac{A_{plot}}{10000}
\]

**Important:** Sample weights must be net weights, excluding the container or bag tare. If the recorded weights include the container, subtract its weight before calculating the dry matter fraction.

## 6. Technologies Used

- Flutter
- Dart
- Android SDK
- Android Studio
- Visual Studio Code
- Git and GitHub

## 7. Project Structure

- `lib/` – Flutter application source code
- `test/` – Automated tests
- `android/` – Android configuration
- `docs/` – Capstone documentation
- `notes/` – Research and development notes
- `screenshots/` – Application screenshots
- `app/` – Android APK distribution

## 8. Installation

Download the Android APK from the repository or its Releases section and install it on a compatible Android device.

## 9. Project Status

- Flutter application developed.
- Automated tests passed.
- Release APK successfully generated.
- APK successfully installed on a TECNO KF6j Android device.
- GitHub publication and documentation are in progress.

## 10. License

License to be determined.

# vermirate_calculator

A new Flutter project.

## Getting Started

This project is a starting point for a Flutter application.

A few resources to get you started if this is your first Flutter project:

- [Learn Flutter](https://docs.flutter.dev/get-started/learn-flutter)
- [Write your first Flutter app](https://docs.flutter.dev/get-started/codelab)
- [Flutter learning resources](https://docs.flutter.dev/reference/learning-resources)

For help getting started with Flutter development, view the
[online documentation](https://docs.flutter.dev/), which offers tutorials,
samples, guidance on mobile development, and a full API reference.

## Application Screenshot

![VermiRate Calculator Home Screen](screenshots/input.png)


![VermiRate Calculator Home Screen](screenshots/output.png)
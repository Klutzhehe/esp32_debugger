# ESP32 Debugger

An all-purpose debugging app for the ESP32, built with Flutter.

## Features

*   **HTTP Client:** Test GET/POST requests and monitor endpoints with a real-time data plotter.
*   **Serial Monitor:** Connect to your ESP32 over a serial connection to send and receive data.

## How to Install and Run

This guide explains how to get the project running on your machine after cloning it from GitHub.

### Prerequisites & Dependencies

Before you begin, you need to install the necessary tools and dependencies on your machine.

#### 1. Core Tools

*   **Git:** Required for cloning the repository. You can download it from [git-scm.com](https://git-scm.com/).
*   **Flutter SDK:** You must have the Flutter SDK installed. Follow the official instructions at [docs.flutter.dev](https://docs.flutter.dev/get-started/install).

#### 2. Platform-Specific Build Tools

You need to install the build tools for the specific platform(s) you want to run the app on.

*   **For Linux Desktop:**
    You will need `clang`, `cmake`, `ninja-build`, and the GTK3 development libraries. On Debian/Ubuntu, you can install them with this command:
    ```bash
    sudo apt-get install -y clang cmake ninja-build libgtk-3-dev
    ```

*   **For Android:**
    Install [Android Studio](https://developer.android.com/studio). Make sure you have the Android SDK and command-line tools set up correctly.

*   **For iOS (macOS only):**
    Install [Xcode](https://developer.apple.com/xcode/) from the Mac App Store.

*   **For Windows Desktop:**
    Install [Visual Studio](https://visualstudio.microsoft.com/) with the **"Desktop development with C++"** workload selected.

#### 3. Project Packages

The project relies on several Flutter packages. These will be downloaded automatically when you run `flutter pub get`.
*   `http`: For making HTTP requests.
*   `fl_chart`: For creating the real-time data plotter.
*   `flutter_libserialport`: For handling serial port communication.

### Step 1: Clone the Repository

Open a terminal and run the following command, replacing the URL with your repository's URL:

```bash
git clone https://github.com/your-username/esp32_debugger.git
cd esp32_debugger
```

### Step 2: Get Dependencies

Once you've cloned the project, fetch all the Flutter packages it depends on by running this command in the project's root directory:

```bash
flutter pub get
```

### Step 3: Run the Application

You're now ready to run the app. Use one of the following commands, depending on which platform you want to run it on:

*   **Linux:** `flutter run -d linux`
*   **Windows:** `flutter run -d windows`
*   **macOS:** `flutter run -d macos`
*   **Android:** `flutter run` (make sure a device is connected or an emulator is running)
*   **iOS:** `flutter run` (make sure a device is connected or a simulator is running)

# NoGradle Android Build Script

This project demonstrates how to build and install an Android application manually using shell scripts, bypassing the Gradle build system. It directly utilizes Android SDK tools like `aapt2`, `d8`, `zipalign`, and `apksigner`.

## Prerequisites

Before running the script, ensure you have the following installed and configured:

1.  **Android SDK**: Ensure the Android SDK is installed.
2.  **Environment Variables**: Set `ANDROID_SDK_ROOT` to your Android SDK installation path.
    ```bash
    export ANDROID_SDK_ROOT=/path/to/android/sdk
    ```
3.  **Build Tools & Platform**: The script currently hardcodes paths for:
    - Build Tools version: **36.0.0**
    - Platform version: **android-36**
    
    *Note: You may need to edit `main.sh` if you have different versions installed.*
4.  **Java Development Kit (JDK)**: `javac` must be in your PATH.
5.  **Utilities**: `zip`, `unzip`, and `adb` must be installed and available in your PATH.

## Project Structure

The script expects the following directory structure:

```
.
├── main.sh             # The build script
├── gen_keys.sh         # Script to generate keystore (referenced in main.sh)
├── debug.keystore      # Keystore for signing (generated if missing)
└── src/
    ├── AndroidManifest.xml
    ├── res/            # Android resources
    └── com/
        └── helloworld/
            └── MainActivity.java
```

## Setup & Usage

1.  **Generate Keystore**
    If you don't have a `debug.keystore`, run the key generation script as suggested by the check in `main.sh`:
    ```bash
    sh gen_keys.sh
    ```
    *(Ensure `gen_keys.sh` handles the creation of `debug.keystore` with alias `androiddebugkey`)*.

2.  **Run the Build Script**
    Execute the main script to compile, package, sign, and install the application:
    ```bash
    ./main.sh
    ```

## What the Script Does

1.  **Checks for Keystore**: Verifies `debug.keystore` presence.
2.  **Clean & Init**: Removes the old `build` directory and creates new structure.
3.  **Compile Resources**: Uses `aapt2 compile` to process resources from `src/res`.
4.  **Link Resources**: Uses `aapt2 link` to generate `app-unsigned.apk` and `R.java`.
5.  **Compile Java**: Compiles `MainActivity.java` and `R.java` using `javac`.
6.  **Dexing**: Converts `.class` files to `.dex` format using `d8`.
7.  **Package**: Adds `classes.dex` to the APK using `zip`.
8.  **Align**: Optimizes the APK using `zipalign`.
9.  **Sign**: Signs the APK using `apksigner`.
10. **Install**: Installs the final `app.apk` to a connected device via `adb`.

## Troubleshooting

- **SDK/Build Tools Not Found**: Check the paths defined at the top of `main.sh` and ensure they match your installed Android SDK versions.
- **Keystore missing**: Run `gen_keys.sh` or create a keystore manually.
- **ADB device not found**: Ensure your Android device is connected and debugging is enabled.

## Gradle Features

1. Declarative & Flexible Build Scripts
- Uses Groovy or Kotlin DSL.
- You describe what you want to build, and Gradle figures out how.
- Supports custom logic, conditions, loops, and functions.

2. Dependency Management
- Automatically downloads dependencies from repositories (Maven Central, Google, etc.).
- Handles transitive dependencies, conflict resolution, and version constraints.
- Supports dependency locking, BOMs, and version catalogs.

3. Incremental Builds & Build Caching
- Only rebuilds what has changed.
- Local and remote build cache speeds up repeated builds.
- Tracks task inputs and outputs for up-to-date checks.

4. Plugin-Based Architecture
- Core functionality is extended via plugins.
- Rich ecosystem: Java, Kotlin, Android, Spring Boot, application, publishing, etc.
- You can write your own plugins.

5. Multi-Project Builds
- Supports large projects with multiple modules.
- Handles inter-module dependencies and parallel execution.

6. High Performance
- Parallel task execution.
- Configuration-on-demand.
- Daemon process for faster subsequent builds.

7. Custom Tasks & Build Logic
- Define your own tasks.
- Create reusable build logic in buildSrc or included builds.

8. Toolchain & Language Support
- Supports Java, Kotlin, Groovy, C/C++, Scala, Android, and more.
- Toolchains allow building with specific JDK versions automatically.

9. Testing & Quality Tools Integration
- Built-in support for JUnit, TestNG, Spock.
- Easy integration with code coverage, static analysis, formatting tools.

10. Continuous Integration Friendly
- Headless operation.
- Rich command-line options.
- Build scans for performance and diagnostics.

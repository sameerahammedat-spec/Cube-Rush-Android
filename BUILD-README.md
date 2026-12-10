# Cube Rush Android project

## Preserved source
- Original game HTML, CSS, JavaScript, audio and fonts are copied into `app/src/main/assets/`.
- Original Java activity is preserved in `app/src/main/java/com/cuberush/game/MainActivity.java`.
- Launcher icons and styles are under `app/src/main/res/`.
- A copy of the original source tree (excluding the report containing plaintext credentials) is retained under `original-source/`.

## App configuration
- `applicationId`: `com.rushgames.cuberush`
- Android `namespace` / Java package: `com.cuberush.game`
- `compileSdk`: 36
- `targetSdk`: 36
- `minSdk`: 24
- `versionCode`: 4 (release 1.4; version codes 2 and 3 have already been used in Google Play)
- `versionName`: 1.4
- Android Gradle Plugin: 8.9.1 (requires Gradle 8.11.1 and JDK 17)

## Build prerequisites
Install JDK 17 and Android SDK Platform 36 + Android SDK Build-Tools 36.0.0. Set `ANDROID_HOME` (or `ANDROID_SDK_ROOT`) to your Android SDK directory. Use the included Gradle wrapper.

## Configure signing
The release signing keystore and credentials must remain in your local working copy and must never be committed to GitHub.

The project expects:
- Keystore: `keystore/cuberush-upload.keystore`
- Local signing properties: `keystore.properties`

From PowerShell in this project folder run:

```powershell
.\configure-signing.ps1
```

Enter the existing keystore password and key password when prompted. The credentials are written to the local `keystore.properties` file, which must remain ignored by Git. Keep a secure offline backup of the upload keystore and its credentials. If the keystore or passwords were exposed outside your private storage, review your Play App Signing upload-key options.

## Build release AAB
After signing is configured and prerequisites are installed:

```powershell
.\gradlew.bat --version
.\gradlew.bat verifyReleaseSigning
.\gradlew.bat bundleRelease
```

Output: `app\build\outputs\bundle\release\app-release.aab`

A successful local Gradle build and device testing are required before uploading the bundle to Google Play Console.

## Important Play signing note
The supplied keystore certificate was reported to match the certificate embedded in the supplied APK (SHA-256 fingerprint):

`A1:DD:7B:1D:C2:D5:EC:D7:25:C9:72:5D:39:79:26:56:5C:46:EF:2D:38:AA:29:6E:9A:16:88:91:C0:9B:F1:3C`

The old APK used package `com.cuberush.game`; this Android project is configured with application ID `com.rushgames.cuberush`. Because the package ID differs, Android treats it as a separate app rather than an in-place update.

Google Play App Signing is recommended. Use the existing key as the upload key if that is how the Play app was originally configured. Never replace or regenerate the upload key without checking the Play Console signing configuration first.

# Cube Rush Android project (reconstructed)

## Preserved source
- Original game HTML, CSS, JavaScript, audio and fonts are copied unchanged to `app/src/main/assets/`.
- Original Java activity is preserved unchanged in `app/src/main/java/com/cuberush/game/MainActivity.java`.
- Original launcher icons and styles are preserved under `app/src/main/res/`.
- The supplied PKCS#12 keystore is preserved at `keystore/cuberush-upload.keystore`.
- A copy of the original source tree (excluding the report containing plaintext credentials) is retained under `original-source/`.

## App configuration
- `applicationId`: `com.rushgames.cuberush`
- Android `namespace` / Java package: `com.cuberush.game`
- `compileSdk`: 36
- `targetSdk`: 36
- `minSdk`: 21
- `versionCode`: 1 (first Play release)
- `versionName`: 1.2
- Android Gradle Plugin: 8.9.1 (requires Gradle 8.11.1 and JDK 17)

## Build prerequisites
Install JDK 17 and Android SDK Platform 36 + Android SDK Build-Tools 36.0.0. Set `ANDROID_HOME` (or `ANDROID_SDK_ROOT`) to your Android SDK directory. Gradle 8.11.1 is required.

## Configure signing
From PowerShell in this project folder run:

```powershell
.\configure-signing.ps1
```

Enter the existing keystore password and key password when prompted. The credentials are stored only in the local ignored file `keystore.properties`. Do not upload or share that file. The keystore password was exposed in the original report, so rotate/re-secure the key credentials if the keystore has ever been shared outside your private storage.

## Build release AAB
After signing is configured and prerequisites are installed:

```powershell
gradle --version
gradle verifyReleaseSigning
gradle bundleRelease
```

Output: `app\build\outputs\bundle\release\app-release.aab`

This ZIP contains reconstructed Gradle project files, not a prebuilt AAB. A successful local Gradle build and device testing are still required.

## Important Play signing note
The supplied keystore certificate matches the certificate embedded in the supplied APK (SHA-256 fingerprint):
`A1:DD:7B:1D:C2:D5:EC:D7:25:C9:72:5D:39:79:26:56:5C:46:EF:2D:38:AA:29:6E:9A:16:88:91:C0:9B:F1:3C`

The old APK used package `com.cuberush.game`; the new Play app is intentionally configured as `com.rushgames.cuberush`. Because the package ID changes, Android treats the new package as a separate app; the old APK cannot be updated in place by the new package.

Google Play App Signing is recommended. Use this existing key as the upload key when configuring the first Play release, and keep a secure offline backup.

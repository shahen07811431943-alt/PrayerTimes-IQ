# Android build and APK delivery

GitHub Actions workflow scaffolds Android host, resolves packages, formats, analyzes, tests and builds debug APK; it uploads app-debug.apk only on success.

Local steps: install Flutter stable + Android SDK + Java; run flutter create --platforms=android . if host is absent; flutter pub get; dart format lib test; flutter analyze; flutter test; flutter build apk --debug. For release, configure protected signing and build --release. Install and verify on a physical Android device.

No APK is declared delivered until a successful run produces an artifact that can be verified/downloaded. Debug APK is for testing, not store release. Never commit signing keys.

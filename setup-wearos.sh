#!/usr/bin/env zsh
# setup-wearos.sh — One-time Galaxy Watch 4/5/6/7 (Wear OS) dev setup
# Run once from the project root: zsh setup-wearos.sh
set -e

echo "=== Step 0: Ensure Android SDK tools are in PATH ==="
ANDROID_HOME_PATH="$HOME/Library/Android/sdk"
if [ -f "$ANDROID_HOME_PATH/platform-tools/adb" ]; then
  export ANDROID_HOME="$ANDROID_HOME_PATH"
  export PATH="$ANDROID_HOME/platform-tools:$ANDROID_HOME/tools:$PATH"
  echo "✓ adb found at $ANDROID_HOME/platform-tools/adb"
  # Persist if not already in .zshrc
  if ! grep -q "platform-tools" ~/.zshrc 2>/dev/null; then
    echo '\nexport ANDROID_HOME="$HOME/Library/Android/sdk"' >> ~/.zshrc
    echo 'export PATH="$ANDROID_HOME/platform-tools:$ANDROID_HOME/tools:$PATH"' >> ~/.zshrc
    echo "  → Added ANDROID_HOME to ~/.zshrc (reload terminal after this script)"
  fi
else
  echo "⚠️  adb not found. Install Android Studio and open SDK Manager → SDK Tools → Android SDK Platform-Tools."
fi

echo ""
echo "=== Step 1: Verify Flutter SDK ==="
flutter --version
flutter doctor -v 2>&1 | grep -E "(Android|✓|✗|!)"

echo ""
echo "=== Step 2: Install Android SDK command-line tools (if missing) ==="
echo "If 'flutter doctor' above shows Android SDK issues, open Android Studio →"
echo "SDK Manager → SDK Tools → check 'Android SDK Command-line Tools' and install."

echo ""
echo "=== Step 3: Accept Android licenses ==="
flutter doctor --android-licenses || true

echo ""
echo "=== Step 4: Get Flutter dependencies ==="
flutter pub get

echo ""
echo "=== Done with automated steps ==="
echo ""
echo "──────────────────────────────────────────────"
echo " Manual steps remaining (one-time, on watch):"
echo "──────────────────────────────────────────────"
echo ""
echo " 1. Enable Developer Mode on Galaxy Watch:"
echo "      Settings → About Watch → Software → tap version 5×"
echo "      Developer options → ADB debugging ON"
echo ""
echo " 2. Connect over Wi-Fi (USB not supported):"
echo "      Settings → Developer options → note the IP address"
echo "      On your Mac:"
echo "        adb connect <WATCH_IP>:5555"
echo "        adb devices   # should list the watch"
echo ""
echo " 3. Run the app:"
echo "        flutter run"
echo "        # hot reload: press r in the terminal"
echo "        flutter run --release"
echo ""
echo " 4. Build a release APK (for sideloading):"
echo "        flutter build apk --release"
echo "        adb install build/app/outputs/flutter-apk/app-release.apk"


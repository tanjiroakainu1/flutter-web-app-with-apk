#!/usr/bin/env bash
# Build Flutter APK for Food Ordering Hermana (app name: Food Ordering).
# Use: ./build_apk.sh [release]
# If JAVA_HOME is invalid, tries to use a system JDK on macOS.

set -e
cd "$(dirname "$0")"

# Prefer a valid JAVA_HOME for Gradle (Android build)
if [ -n "$JAVA_HOME" ] && [ ! -x "$JAVA_HOME/bin/java" ]; then
  if command -v /usr/libexec/java_home >/dev/null 2>&1; then
    JAVA_HOME=$(/usr/libexec/java_home 2>/dev/null || true)
  fi
  if [ -n "$JAVA_HOME" ] && [ -x "$JAVA_HOME/bin/java" ]; then
    export JAVA_HOME
    echo "Using JAVA_HOME=$JAVA_HOME"
  else
    unset JAVA_HOME
    echo "Unset invalid JAVA_HOME; Gradle will use java from PATH."
  fi
fi

echo "Building APK..."
if [ "$1" = "release" ]; then
  flutter build apk --release
  echo "Done. Release APK: build/app/outputs/flutter-apk/app-release.apk"
else
  flutter build apk --debug
  echo "Done. Debug APK: build/app/outputs/flutter-apk/app-debug.apk"
fi

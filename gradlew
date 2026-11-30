#!/bin/sh
set -e
APP_NAME="gradlew"
APP_HOME=$(pwd -P)

GRADLE_VERSION="8.7"
GRADLE_DIST_URL="https://services.gradle.org/distributions/gradle-${GRADLE_VERSION}-bin.zip"
CACHE_DIR="${HOME}/.gradle/wrapper/dists/gradle-${GRADLE_VERSION}-bin"

mkdir -p "$CACHE_DIR"
ZIP_FILE="$CACHE_DIR/gradle-${GRADLE_VERSION}-bin.zip"

if [ ! -f "$ZIP_FILE" ]; then
  curl -fsSL "$GRADLE_DIST_URL" -o "$ZIP_FILE"
fi

UNPACK_DIR="$CACHE_DIR/unpacked"
if [ ! -d "$UNPACK_DIR/gradle-${GRADLE_VERSION}" ]; then
  mkdir -p "$UNPACK_DIR"
  unzip -q -o "$ZIP_FILE" -d "$UNPACK_DIR"
fi

exec "$UNPACK_DIR/gradle-${GRADLE_VERSION}/bin/gradle" -p "$APP_HOME" "$@"

#!/bin/sh
# Uso: ./bump-version.sh 1.2.0  -> actualiza la version en index.html y version.json
V="$1"; [ -z "$V" ] && { echo "Uso: $0 X.Y.Z"; exit 1; }
sed -i -E "s/\?v=[0-9]+\.[0-9]+\.[0-9]+/?v=$V/g; s/APP_VERSION='[0-9.]+'/APP_VERSION='$V'/; s/name=\"app-version\" content=\"[0-9.]+\"/name=\"app-version\" content=\"$V\"/; s/Versión [0-9.]+/Versión $V/" index.html
printf '{"version":"%s"}\n' "$V" > version.json
echo "Version $V aplicada"

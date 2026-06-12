#!/bin/bash

set -e

APP_NAME="hello_world"
APP_TITLE="Hello World"
APP_VERSION="1.0.0"

echo "===================================="
echo " Build Flutter Linux Release"
echo "===================================="

flutter clean
flutter pub get
flutter build linux --release

echo "===================================="
echo " Membuat AppDir"
echo "===================================="

rm -rf AppDir

mkdir -p AppDir/usr/bin

echo "===================================="
echo " Menyalin Bundle Flutter"
echo "===================================="

cp -r build/linux/x64/release/bundle/* AppDir/usr/bin/

echo "===================================="
echo " Menyalin Icon"
echo "===================================="

cp assets/logo.png AppDir/${APP_NAME}.png

echo "===================================="
echo " Membuat Desktop File"
echo "===================================="

cat > AppDir/${APP_NAME}.desktop << EOF
[Desktop Entry]
Type=Application
Name=${APP_TITLE}
Exec=${APP_NAME}
Icon=${APP_NAME}
Categories=Utility;
Terminal=false
EOF

echo "===================================="
echo " Membuat AppRun"
echo "===================================="

cat > AppDir/AppRun << EOF
#!/bin/bash

HERE="\$(dirname "\$(readlink -f "\$0")")"

cd "\$HERE/usr/bin"

exec ./${APP_NAME} "\$@"
EOF

chmod +x AppDir/AppRun

echo "===================================="
echo " Verifikasi Struktur"
echo "===================================="

tree AppDir

echo "===================================="
echo " Membuat AppImage"
echo "===================================="

ARCH=x86_64 \
appimagetool \
AppDir \
${APP_TITLE// /}-${APP_VERSION}-x86_64.AppImage

echo ""
echo "===================================="
echo " SELESAI"
echo "===================================="

echo "File hasil:"
ls -lh *.AppImage

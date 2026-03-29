pkgdesc="Integrated development environment for Android apps"

pkgver() {
    curl -fsSL https://developer.android.com/studio | grep href | db_sponge grep linux.tar.gz --color=auto | head -n1 | grep -Eo 'https://[^"]+' | db_sponge grep -Eo '[0-9.]{5,}' | head -n1
}

source=(
    "android-studio.tar.gz::https://redirector.gvt1.com/edgedl/android/studio/ide-zips/${pkgver}/android-studio-${pkgver}-linux.tar.gz"
)

package() {
    mkdir -p "${pkg}/opt/android-studio"
    cp -lRT "${src}/android-studio/." "${pkg}/opt/android-studio/"

    mkdir -p "${pkg}/usr/bin"
    ln -s "/opt/android-studio/bin/studio" "${pkg}/usr/bin/android-studio"

    mkdir -p "${pkg}/usr/share/pixmaps"
    ln -s "/opt/android-studio/bin/studio.png" "${pkg}/usr/share/pixmaps/android-studio.png"

    mkdir -p "${pkg}/usr/share/applications"
    tee "${pkg}/usr/share/applications/android-studio.desktop" <<EOF >/dev/null
[Desktop Entry]
Name=Android Studio
Exec=android-studio
Terminal=false
Type=Application
Icon=android-studio
StartupWMClass=Android Studio
Comment=Integrated development environment for Android apps
Categories=Text;Editor;
EOF
}

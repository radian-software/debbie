pkgdesc="Besotted web browser by totally-not-Google"

pkgver() {
    https --ignore-stdin www.googleapis.com/download/storage/v1/b/chromium-browser-snapshots/o/Linux_x64%2FLAST_CHANGE alt==media
}

source=(
    "chromium.zip::https://www.googleapis.com/download/storage/v1/b/chromium-browser-snapshots/o/Linux_x64%2F${pkgver}%2Fchrome-linux.zip?alt=media"
    "chromium.png::https://www.chromium.org/_assets/icon-chromium-96.png"
)

package() {
    mkdir -p "${pkg}/opt/chromium"
    cp -lR "${src}/chromium/." "${pkg}/opt/chromium/"

    mkdir -p "${pkg}/usr/bin"
    ln -sT /opt/chromium/chrome "${pkg}/usr/bin/chromium-browser"

    mkdir -p "${pkg}/usr/share/applications"
    cat <<"EOF" >"${pkg}/usr/share/applications/chromium-browser.desktop"
[Desktop Entry]
Version=1.0
Name=Chromium Web Browser
Exec=chromium-browser %U
Terminal=false
Type=Application
Icon=chromium-browser
Categories=Network;WebBrowser;
EOF

    mkdir -p "${pkg}/usr/share/pixmaps"
    ln -T "${src}/chromium.png" "${pkg}/usr/share/pixmaps/chromium-browser.png"
}

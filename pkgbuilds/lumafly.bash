pkgdesc="An installer for Hollow Knight mods written in Avalonia - improved fork"

pkgver() {
    db_github_latest TheMulhima/Lumafly
}

source=(
    "lumafly.zip::https://github.com/TheMulhima/Lumafly/releases/download/v${pkgver}/Lumafly-Linux.zip"
    "lumafly.png::https://github.com/TheMulhima/Lumafly/raw/v${pkgver}/Lumafly/Assets/Lumafly.png"
)

package() {
    mkdir -p "${pkg}/usr/bin"
    ln "${src}/lumafly/Lumafly" "${pkg}/usr/bin/lumafly"

    mkdir -p "${pkg}/opt/lumafly"
    ln -T "${src}/lumafly.png" "${pkg}/opt/lumafly/logo.png"

    mkdir -p "${pkg}/usr/share/applications"
    tee <<"EOF" >"${pkg}/usr/share/applications/lumafly.desktop"
[Desktop Entry]
Name=Lumafly
Exec=lumafly
Terminal=false
Type=Application
Icon=/opt/lumafly/logo.png
StartupWMClass=Lumafly
Comment=Hollow Knight modloader
Categories=Game;
EOF
}

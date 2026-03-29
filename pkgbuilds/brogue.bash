pkgdesc="Brave the Dungeons of Doom!"

pkgver() {
    db_github_latest tmewett/BrogueCE
}

source=(
    "brogue.tar.gz::https://github.com/tmewett/BrogueCE/releases/download/v${pkgver}/BrogueCE-${pkgver}-linux-x86_64.tar.gz"
)

depends=(
    libsdl2-2.0-0
    libsdl2-image-2.0-0
)

package() {
    # Copy the data and binaries into the package.
    mkdir -p "${pkg}/opt/brogue"
    cp -lR "${src}/brogue/." "${pkg}/opt/brogue/"

    # The game expects to be able to write user save data into the
    # same directory as its binary is located in. To make it work as a
    # system package, we make the launcher symlink the binaries into
    # the user's home directory and then launch from there, so that
    # save data is written into home.
    mkdir -p "${pkg}/usr/games"
    tee "${pkg}/usr/games/brogue" <<"EOF" >/dev/null
#!/usr/bin/env bash
set -e
mkdir -p "${HOME}/.local/share/brogue/bin"
cd "${HOME}/.local/share/brogue/bin"
ln -sf /opt/brogue/bin/* ./
exec ./brogue "$@"
EOF
    chmod +x "${pkg}/usr/games/brogue"

    mkdir -p "${pkg}/usr/share/applications"
    tee "${pkg}/usr/share/applications/brogue.desktop" <<"EOF" >/dev/null
[Desktop Entry]
Name=Brogue
Exec=brogue
Terminal=false
Type=Application
Icon=/opt/brogue/bin/assets/icon.png
StartupWMClass=Brogue
Comment=Brave the Dungeons of Doom!
Categories=Game;
EOF
}

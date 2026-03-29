# https://flashpointarchive.org/datahub/Linux_Support

pkgdesc="Flashpoint Archive is a community effort to preserve games and animations from the web"

pkgver() {
    curl -fsSL https://flashpointarchive.org/datahub/Linux_Support | grep download.flashpointarchive.org | grep _lin_ | grep -Eo 'fp[0-9.]+[^.]+' | sed -E 's/fp([^_]+)_lin_(.+)/\1-\2/'
}

source=(
    "flashpoint.7z::https://download.flashpointarchive.org/upload/fp${pkgver%%-*}_lin_${pkgver##*-}.7z"
    "flashpoint.svg::https://bluemaxima.org/flashpoint/images/logo.svg"
)

makedepends=(
    inkscape
    p7zip-full
)

depends=(
    docker-ce
    libgtk-3-0
    libgtk2.0-0
    libnss3
    libxcomposite1:i386
    libxt6
    php
    pipewire-pulse
    wine
    xserver-xorg-core
    xwayland
)

package() {
    (
        mkdir -p "${pkg}/opt/flashpoint"
        cd "${pkg}/opt/flashpoint"
        7za -aoa x "${src}/flashpoint.7z"
    )

    mkdir -p "${pkg}/usr/bin"
    tee <<"EOF" >"${pkg}/usr/bin/flashpoint"
#!/usr/bin/env bash

set -euo pipefail

if [[ ! -d "${HOME}/.local/share/flashpoint" ]]; then
    echo >&2 "Initializing ${HOME}/.local/share/flashpoint..."
    cp -RT /opt/flashpoint "${HOME}/.local/share/flashpoint"
    echo >&2 "Initializing ${HOME}/.local/share/flashpoint...done"
fi

exec "${HOME}/.local/share/flashpoint/start-flashpoint.sh" "$@"
EOF
    chmod +x "${pkg}/usr/bin/flashpoint"

    inkscape -w 1024 -h 1024 "${src}/flashpoint.svg" -o "${pkg}/opt/flashpoint/logo.png"

    mkdir -p "${pkg}/usr/share/applications"
    tee <<"EOF" >"${pkg}/usr/share/applications/flashpoint.desktop"
[Desktop Entry]
Name=Flashpoint Infinity
Exec=flashpoint
Terminal=false
Type=Application
Icon=/opt/flashpoint/logo.png
StartupWMClass=Flashpoint
Comment=Webgame preservation project
Categories=Game;
EOF

    # Permissions seem to be broken for some directories
    chmod -R a=u,go-w "${pkg}"
}

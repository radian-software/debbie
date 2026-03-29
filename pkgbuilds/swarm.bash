pkgdesc="Terminal-based 2D programming and resource gathering game"

pkgver() {
    db_github_latest swarm-game/swarm
}

source=(
    "swarm::https://github.com/swarm-game/swarm/releases/download/${pkgver}/swarm-Linux-x86_64"
    "swarm-data.zip::https://github.com/swarm-game/swarm/releases/download/${pkgver}/swarm-data.zip"
)

package() {
    mkdir -p "${pkg}/usr/games"
    tee "${pkg}/usr/games/swarm" <<"EOF" >/dev/null
#!/usr/bin/env bash
set -euo pipefail
mkdir -p "${HOME}/.local/share/swarm"
ln -sf /opt/swarm/resources/* "${HOME}/.local/share/swarm/"
exec /opt/swarm/bin/swarm "$@"
EOF
    chmod +x "${pkg}/usr/games/swarm"

    mkdir -p "${pkg}/opt/swarm/resources"
    unzip "${src}/swarm-data.zip" -d "${pkg}/opt/swarm/resources"

    mkdir -p "${pkg}/opt/swarm/bin"
    cp "${src}/swarm" "${pkg}/opt/swarm/bin/"
    chmod +x "${pkg}/opt/swarm/bin/swarm"
}

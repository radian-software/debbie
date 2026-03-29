pkgdesc="Buttplug.io frontend application"

pkgver() {
    db_github_latest intiface/intiface-central
}

source=(
    "intiface.zip::https://github.com/intiface/intiface-central/releases/download/v${pkgver}/intiface_central_v${pkgver}-linux-ubuntu-22.04-x64.zip"
)

package() {
    mkdir -p "${pkg}/opt/intiface-central"
    cp -lRP "${src}/intiface/." "${pkg}/opt/intiface-central/"

    # https://aur.archlinux.org/cgit/aur.git/tree/run_intiface_central?h=intiface-central-bin
    mkdir -p "${pkg}/usr/bin"
    cat <<"EOF" >"${pkg}/usr/bin/run_intiface_central"
#!/usr/bin/env bash
set -euo pipefail
cd /opt/intiface-central
exec ./intiface_central "$@"
EOF
    chmod +x "${pkg}/usr/bin/run_intiface_central"

    mkdir -p "${pkg}/usr/share/applications"
    ln -s /opt/intiface-central/com.nonpolynomial.intiface_central.desktop \
       "${pkg}/usr/share/applications/"

    sed -Ei "s|^Icon=.*|Icon=/opt/intiface-central/data/flutter_assets/assets/icons/intiface_central_icon.png|" "${pkg}/opt/intiface-central/com.nonpolynomial.intiface_central.desktop"
}

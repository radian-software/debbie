pkgdesc="APT repository for Waydroid"

pkgver() {
    echo "1-${osnum}-$(date +%Y-%m)"
}

source=(
    "waydroid.gpg::https://repo.waydro.id/waydroid.gpg"
)

package() {
    mkdir -p "${pkg}/usr/share/keyrings"
    ln "${src}/waydroid.gpg" "${pkg}/usr/share/keyrings/waydroid.gpg"

    mkdir -p "${pkg}/etc/apt/sources.list.d"
    tee <<EOF >"${pkg}/etc/apt/sources.list.d/waydroid.list"
deb [arch=amd64 signed-by=/usr/share/keyrings/waydroid.gpg] https://repo.waydro.id/ ${osrel} main
EOF
}

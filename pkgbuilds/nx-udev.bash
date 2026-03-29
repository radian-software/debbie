pkgdesc="udev rule allowing communication with the Nintendo Switch without root"

pkgver() {
    db_github_latest pheki/nx-udev
}

source=(
    "nx-udev.deb::https://github.com/pheki/nx-udev/releases/download/v${pkgver}/nx-udev_${pkgver}_all.deb"
)

package() {
    dpkg-deb -R "${src}/nx-udev.deb" "${pkg}"
}

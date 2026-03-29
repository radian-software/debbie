pkgver() {
    db_github_latest radian-software/pass-ln
}

source=(
    "pass-ln.deb::https://github.com/radian-software/pass-ln/releases/download/v${pkgver}/pass-extension-ln-${pkgver}.deb"
)

package() {
    dpkg-deb -R "${src}/pass-ln.deb" "${pkg}"
}

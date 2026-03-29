pkgver() {
    db_github_latest rmcrackan/Libation
}

source=(
    "libation.deb::https://github.com/rmcrackan/Libation/releases/download/v${pkgver}/Libation.${pkgver}-linux-chardonnay-amd64.deb"
)

package() {
    dpkg-deb -R "${src}/libation.deb" "${pkg}"
}

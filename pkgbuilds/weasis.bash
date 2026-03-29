pkgver() {
    db_github_latest nroduit/Weasis
}

source=(
    "weasis.deb::https://github.com/nroduit/Weasis/releases/download/v${pkgver}/weasis_${pkgver}-1_amd64.deb"
)

package() {
    dpkg-deb -R "${src}/weasis.deb" "${pkg}"
}

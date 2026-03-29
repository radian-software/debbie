pkgver() {
    db_github_latest SpacingBat3/WebCord
}

source=(
    "webcord.deb::https://github.com/SpacingBat3/WebCord/releases/download/v${pkgver}/webcord_${pkgver}_amd64.deb"
)

package() {
    dpkg-deb -R "${src}/webcord.deb" "${pkg}"
}

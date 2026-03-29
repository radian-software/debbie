pkgver() {
    db_github_latest goreleaser/goreleaser
}

source=(
    "goreleaser.deb::https://github.com/goreleaser/goreleaser/releases/download/v${pkgver}/goreleaser_${pkgver}_amd64.deb"
)

package() {
    dpkg-deb -R "${src}/goreleaser.deb" "${pkg}"
}

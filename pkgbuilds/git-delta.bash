pkgver() {
    db_github_latest dandavison/delta
}

source=(
    "git-delta.deb::https://github.com/dandavison/delta/releases/download/${pkgver}/git-delta_${pkgver}_amd64.deb"
)

package() {
    dpkg-deb -R "${src}/git-delta.deb" "${pkg}"
}

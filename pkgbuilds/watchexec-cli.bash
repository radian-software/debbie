pkgver() {
    db_github_latest watchexec/watchexec
}

source=(
    "watchexec.deb::https://github.com/watchexec/watchexec/releases/download/v${pkgver}/watchexec-${pkgver}-x86_64-unknown-linux-musl.deb"
)

package() {
    dpkg-deb -R "${src}/watchexec.deb" "${pkg}"
}

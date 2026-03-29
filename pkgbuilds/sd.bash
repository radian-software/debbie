pkgdesc="Intuitive find & replace CLI (sed alternative)"

pkgver() {
    db_github_latest chmln/sd
}

source=(
    "sd.tar.gz::https://github.com/chmln/sd/releases/download/v${pkgver}/sd-v${pkgver}-x86_64-unknown-linux-gnu.tar.gz"
)

package() {
    mkdir -p "${pkg}/usr/bin"
    ln "${src}/sd/sd" "${pkg}/usr/bin/"

    mkdir -p "${pkg}/usr/share/man/man1"
    ln "${src}/sd"/*.1 "${pkg}/usr/share/man/man1/"
}

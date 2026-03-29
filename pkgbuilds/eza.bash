pkgdesc="A modern, maintained replacement for ls"

pkgver() {
    db_github_latest eza-community/eza | sed 's/^0.18.18$/0.18.17/'
}

source=(
    "eza.tar.gz::https://github.com/eza-community/eza/releases/download/v${pkgver}/eza_x86_64-unknown-linux-gnu.tar.gz"
)

package() {
    mkdir -p "${pkg}/usr/bin"
    ln "${src}/eza/eza" "${pkg}/usr/bin/eza"
}

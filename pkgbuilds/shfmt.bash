pkgdesc="Formats shell programs"

pkgver() {
    db_github_latest mvdan/sh
}

source=(
    "shfmt::https://github.com/mvdan/sh/releases/download/v${pkgver}/shfmt_v${pkgver}_linux_amd64"
)

package() {
    chmod +x "${src}/shfmt"
    mkdir -p "${pkg}/usr/bin"
    ln "${src}/shfmt" "${pkg}/usr/bin/"
}

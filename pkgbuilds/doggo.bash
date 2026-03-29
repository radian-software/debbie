pkgdesc="Command-line DNS Client for Humans"

pkgver() {
    db_github_latest mr-karan/doggo
}

source=(
    "doggo.tar.gz::https://github.com/mr-karan/doggo/releases/download/v${pkgver}/doggo_${pkgver}_Linux_x86_64.tar.gz"
)

package() {
    mkdir -p "${pkg}/usr/bin"
    ln "${src}/doggo/doggo" "${pkg}/usr/bin/"
}

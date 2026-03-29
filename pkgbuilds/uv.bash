pkgdesc="An extremely fast Python package and project manager, written in Rust"

pkgver() {
    db_github_latest astral-sh/uv
}

source=(
    "uv.tar.gz::https://github.com/astral-sh/uv/releases/download/${pkgver}/uv-x86_64-unknown-linux-gnu.tar.gz"
)

package() {
    mkdir -p "${pkg}/usr/bin"
    ln "${src}/uv"/* "${pkg}/usr/bin/"
}

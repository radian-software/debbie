pkgver() {
    db_github_latest railwayapp/cli
}

source=(
    "railway.tar.gz::https://github.com/railwayapp/cli/releases/download/v${pkgver}/railway-v${pkgver}-x86_64-unknown-linux-gnu.tar.gz"
)

package() {
    mkdir -p "${pkg}/usr/bin"
    ln "${src}/railway/railway" "${pkg}/usr/bin/railway"
}

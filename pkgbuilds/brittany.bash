pkgdesc="Haskell source code formatter"

pkgver() {
    db_github_latest lspitzner/brittany
}

source=(
    "brittany.tar.gz::https://github.com/lspitzner/brittany/archive/${pkgver}.tar.gz"
)

makedepends=(
    haskell-stack
    libncurses-dev
)

depends=(
    libgmp10
    libtinfo6
)

package() {
    (
        cd "${src}/brittany"
        stack build
        stack install --local-bin-path "${pkg}/usr/bin"
    )
}

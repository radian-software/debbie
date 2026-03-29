pkgdesc="Code intelligence for Haskell"

pkgver() {
    db_github_latest haskell/haskell-language-server
}

source=(
    "hls.tar.xz::https://downloads.haskell.org/~hls/haskell-language-server-${pkgver}/haskell-language-server-${pkgver}-x86_64-linux-deb10.tar.xz"
)

package() {
    mkdir -p "${pkg}/opt/haskell-language-server"
    cp -lR "${src}/hls/." "${pkg}/opt/haskell-language-server/"

    mkdir -p "${pkg}/usr/bin"
    ln -s "/opt/haskell-language-server/bin"/* "${pkg}/usr/bin/"
}

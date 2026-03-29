pkgdesc="Synchronize calendars and contacts"

pkgver() {
    db_sourcehut_latest whynothugo/pimsync
}

source=(
    "pimsync.tar.gz::https://git.sr.ht/~whynothugo/pimsync/archive/v${pkgver}.tar.gz"
)

makedepends=(
    "cargo (>=1.90.0)"
    libsqlite3-dev
    rustc
)

depends=(
    libc6
    libsqlite3-0
)

package() {
    cd "${src}/pimsync"

    make build PIMSYNC_VERSION="${pkgver}"
    make install PREFIX=/usr DESTDIR="${pkg}"
}

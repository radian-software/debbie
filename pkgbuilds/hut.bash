pkgdesc="A CLI tool for sr.ht"

pkgver() {
    db_sourcehut_latest xenrox/hut
}

source=(
    "hut.tar.gz::https://git.sr.ht/~xenrox/hut/archive/v${pkgver}.tar.gz"
)

makedepends=(
    golang
    scdoc
)

package() {
    cd "${src}/hut"

    make
    make install PREFIX="${pkg}"
}

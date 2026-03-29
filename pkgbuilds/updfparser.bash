pkgdesc="A very simple PDF parser that will load PDF objects without interpretation"

pkgver() {
    echo 33-6060d123441a06df699eb275ae5ffdd50409b8f3
}

source=(
    "updfparser.tar.gz::https://forge.soutade.fr/soutade/uPDFParser/archive/${pkgver#*-}.tar.gz"
)

makedepends=(
    g++
)

package() {
    cd "${src}/updfparser"
    make BUILD_SHARED=1 BUILD_STATIC=1

    mkdir -p "${pkg}/usr/lib"
    ln libupdfparser.* "${pkg}/usr/lib/"

    mkdir -p "${pkg}/usr/include"
    ln include/* "${pkg}/usr/include/"
}

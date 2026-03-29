pkgdesc="Free implementation of Adobe's ADEPT protocol used to add DRM on ePub/PDF files"

pkgver() {
    curl -fsSL https://forge.soutade.fr/soutade/libgourou/releases.rss | grep '<title>Libgourou' | sort -V | tail -n1 | grep -Eo '[0-9.]+'
}

source=(
    "libgourou.tar.gz::https://forge.soutade.fr/soutade/libgourou/archive/v${pkgver}.tar.gz"
)

makedepends=(
    g++
    libpugixml-dev
    libssl-dev
    libzip-dev
    updfparser
)

depends=(
    libpugixml1v5
    libzip4
)

package() {
    cd "${src}/libgourou"

    mkdir -p lib/updfparser/include
    ln -sf /usr/include/uPDF* ./lib/updfparser/include/
    ln -sf /usr/lib/libupdf* ./lib/updfparser/

    make BUILD_SHARED=1 BUILD_STATIC=1

    mkdir -p "${pkg}/usr/lib"
    ln *.a *.so "${pkg}/usr/lib/"

    mkdir -p "${pkg}/usr/bin"
    cd utils
    ln acsmdownloader adept_activate adept_loan_mgt adept_remove "${pkg}/usr/bin/"
}

pkgdesc="Nintendo Switch software manager"

pkgver() {
    echo 658
}

source=(
    "DBI.nro::https://github.com/rashevskyv/dbi/releases/download/${pkgver}/DBI.nro"
    "dbibackend.tar.xz::https://github.com/rashevskyv/dbi/releases/download/${pkgver}/dbibackend.tar.xz"
)

depends=(
    libusb-1.0-0
    python3
    python3-tk
    python3-usb
)

package() {
    mkdir -p "${pkg}/usr/share/switch"
    ln "${src}/DBI.nro" "${pkg}/usr/share/switch/"

    mkdir -p "${pkg}/usr/bin"
    ln "${src}/dbibackend/dbibackend" "${pkg}/usr/bin/"
}

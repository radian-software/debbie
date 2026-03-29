pkgdesc="Stub package for updated pipewire to satisfy dep"

pkgver() {
    echo "999:999"
}

depends=(
    libpipewire-0.3-0
)

package() {
    mkdir -p "${pkg}/DEBIAN"
}

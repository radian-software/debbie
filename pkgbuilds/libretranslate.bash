pkgdesc="Free and Open Source Machine Translation API"

pkgver() {
    db_pypi_latest libretranslate
}

makedepends=(
    python3-pip
)

depends=(
    python3
)

package() {
    pip3 install libretranslate=="${pkgver}" --root "${pkg}" --prefix /opt/libretranslate --ignore-installed

    mkdir -p "${pkg}/usr/bin"
    db_python_bin_script /opt/libretranslate "${bin}" </dev/null > "${pkg}/usr/bin/libretranslate"
    chmod +x "${pkg}/usr/bin/libretranslate"
}

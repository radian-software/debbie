pkgdesc="Meson is a build system designed to increase programmer productivity"

pkgver() {
    db_pypi_latest meson
}

makedepends=(
    python3-pip
)

depends=(
    python3
    ninja-build
)

package() {
    pip3 install "meson==${pkgver}" --root "${pkg}" --prefix /opt/meson --ignore-installed

    mkdir -p "${pkg}/usr/bin"
    db_python_bin_script /opt/meson meson > "${pkg}/usr/bin/meson"
    chmod +x "${pkg}/usr/bin/meson"
}

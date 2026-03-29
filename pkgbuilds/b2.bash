pkgdesc="The command-line tool that gives easy access to all of the capabilities of B2 Cloud Storage"

pkgver() {
    db_pypi_latest b2
}

makedepends=(
    python3-pip
)

depends=(
    python3
)

package() {
    pip3 install "b2[full]==${pkgver}" --root "${pkg}" --prefix /opt/b2 --ignore-installed

    mkdir -p "${pkg}/usr/bin"
    db_python_bin_script /opt/b2 b2 > "${pkg}/usr/bin/b2"
    chmod +x "${pkg}/usr/bin/b2"
}

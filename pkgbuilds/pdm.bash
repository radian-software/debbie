pkgdesc="A modern Python package and dependency manager supporting the latest PEP standards"

pkgver() {
    db_pypi_latest pdm
}

makedepends=(
    python3-pip
)

depends=(
    python3
    python3-pip
    python3-virtualenv
)

package() {
    pip3 install pdm=="${pkgver}" --root "${pkg}" --prefix /opt/pdm --ignore-installed

    mkdir -p "${pkg}/usr/bin"
    db_python_bin_script /opt/pdm pdm > "${pkg}/usr/bin/pdm"
    chmod +x "${pkg}/usr/bin/pdm"
}

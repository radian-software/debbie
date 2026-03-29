pkgdesc="Python Development Workflow for Humans"

pkgver() {
    db_pypi_latest pipenv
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
    pip3 install pipenv=="${pkgver}" --root "${pkg}" --prefix /opt/pipenv --ignore-installed

    mkdir -p "${pkg}/usr/bin"
    db_python_bin_script /opt/pipenv pipenv > "${pkg}/usr/bin/pipenv"
    chmod +x "${pkg}/usr/bin/pipenv"
}

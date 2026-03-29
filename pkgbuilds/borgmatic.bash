pkgdesc="Simple, configuration-driven backup software for servers and workstations"

pkgver() {
    db_pypi_latest borgmatic
}

makedepends=(
    python3-pip
)

depends=(
    python3
    borgbackup
    xxhash
)

package() {
    pip3 install borgmatic=="${pkgver}" --root "${pkg}" --prefix /opt/borgmatic --ignore-installed

    mkdir -p "${pkg}/usr/bin"
    db_python_bin_script /opt/borgmatic borgmatic > "${pkg}/usr/bin/borgmatic"
    chmod +x "${pkg}/usr/bin/borgmatic"
}

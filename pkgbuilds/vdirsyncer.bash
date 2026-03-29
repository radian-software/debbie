pkgdesc="Synchronize calendars and contacts"

pkgver() {
    db_pypi_latest vdirsyncer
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
    pip3 install "vdirsyncer[google]==${pkgver}" --root "${pkg}" --prefix /opt/vdirsyncer --ignore-installed

    mkdir -p "${pkg}/usr/bin"
    db_python_bin_script /opt/vdirsyncer vdirsyncer > "${pkg}/usr/bin/vdirsyncer"
    chmod +x "${pkg}/usr/bin/vdirsyncer"
}

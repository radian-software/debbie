pkgdesc="Download a large file from Google Drive"

pkgver() {
    db_pypi_latest gdown
}

makedepends=(
    python3-pip
)

depends=(
    python3
)

package() {
    pip3 install gdown=="${pkgver}" --root "${pkg}" --prefix /opt/gdown --ignore-installed

    mkdir -p "${pkg}/usr/bin"
    db_python_bin_script /opt/gdown gdown > "${pkg}/usr/bin/gdown"
    chmod +x "${pkg}/usr/bin/gdown"
}

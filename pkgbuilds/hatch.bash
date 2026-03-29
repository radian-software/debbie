pkgdesc="Modern, extensible Python project manager"

pkgver() {
    db_pypi_latest hatch
}

makedepends=(
    python3-pip
)

depends=(
    python3
    python3-pip
    python3-virtualenv
    uv
)

package() {
    pip3 install hatch=="${pkgver}" --root "${pkg}" --prefix /opt/hatch --ignore-installed

    mkdir -p "${pkg}/usr/bin"
    db_python_bin_script /opt/hatch hatch > "${pkg}/usr/bin/hatch"
    chmod +x "${pkg}/usr/bin/hatch"
}

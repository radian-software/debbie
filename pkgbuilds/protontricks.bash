pkgdesc="A wrapper that does winetricks things for Proton enabled games"

pkgver() {
    db_pypi_latest protontricks
}

makedepends=(
    python3-pip
)

depends=(
    python3
    python3-pip
    python3-virtualenv
    winetricks
    zenity
)

package() {
    pip3 install protontricks=="${pkgver}" --root "${pkg}" --prefix /opt/protontricks --ignore-installed

    mkdir -p "${pkg}/usr/bin"
    db_python_bin_script /opt/protontricks protontricks > "${pkg}/usr/bin/protontricks"
    chmod +x "${pkg}/usr/bin/protontricks"
}

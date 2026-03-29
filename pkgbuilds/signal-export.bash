pkgdesc="Export your Signal chats to markdown files with attachments"

pkgver() {
    db_pypi_latest signal-export
}

makedepends=(
    python3-pip
)

depends=(
    python3
)

package() {
    pip3 install "signal-export==${pkgver}" --root "${pkg}" --prefix /opt/signal-export --ignore-installed

    mkdir -p "${pkg}/usr/bin"
    db_python_bin_script /opt/signal-export sigexport > "${pkg}/usr/bin/sigexport"
    chmod +x "${pkg}/usr/bin/sigexport"
}

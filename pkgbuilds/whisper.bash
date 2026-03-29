pkgdesc="Robust Speech Recognition via Large-Scale Weak Supervision"

pkgver() {
    db_pypi_latest openai-whisper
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
    pip3 install openai-whisper=="${pkgver}" --root "${pkg}" --prefix /opt/whisper --ignore-installed

    mkdir -p "${pkg}/usr/bin"
    db_python_bin_script /opt/whisper whisper > "${pkg}/usr/bin/whisper"
    chmod +x "${pkg}/usr/bin/whisper"
}

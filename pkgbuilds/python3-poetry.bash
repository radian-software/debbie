pkgdesc="Python dependency management and packaging made easy"

pkgver() {
    db_pypi_latest poetry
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
    pip3 install poetry=="${pkgver}" --root "${pkg}" --prefix /opt/poetry --ignore-installed

    mkdir -p "${pkg}/usr/bin"
    db_python_bin_script /opt/poetry poetry > "${pkg}/usr/bin/poetry" <<"EOF"
# https://github.com/python-poetry/poetry/issues/1917
import os
os.environ["PYTHON_KEYRING_BACKEND"] = "keyring.backends.null.Keyring"
EOF
    chmod +x "${pkg}/usr/bin/poetry"
}

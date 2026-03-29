pkgdesc="Command Line Interface for AWS EC2 Instance Connect"

pkgver() {
    db_pypi_latest ec2instanceconnectcli
}

makedepends=(
    python3-pip
)

depends=(
    python3
)

package() {
    # Explicitly install pyopenssl for
    # https://stackoverflow.com/a/75053968
    pip3 install pyopenssl ec2instanceconnectcli=="${pkgver}" --root "${pkg}" --prefix /opt/ec2-instance-connect-cli --ignore-installed

    mkdir -p "${pkg}/usr/bin"
    db_python_bin_script /opt/ec2-instance-connect-cli mssh > "${pkg}/usr/bin/mssh"
    chmod +x "${pkg}/usr/bin/mssh"
}

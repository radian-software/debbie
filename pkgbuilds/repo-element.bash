pkgdesc="APT repository for Element Matrix client"

pkgver() {
    date +%Y-%m
}

source=(
    "element.gpg::https://packages.element.io/debian/element-io-archive-keyring.gpg"
)

package() {
    mkdir -p "${pkg}/usr/share/keyrings"
    ln "${src}/element.gpg" "${pkg}/usr/share/keyrings/element.gpg"

    mkdir -p "${pkg}/etc/apt/sources.list.d"
    tee <<"EOF" >"${pkg}/etc/apt/sources.list.d/element.list"
deb [arch=amd64 signed-by=/usr/share/keyrings/element.gpg] https://packages.element.io/debian/ default main
EOF
}

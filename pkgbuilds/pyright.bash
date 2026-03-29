pkgdesc="Full-featured, standards-based static type checker for Python"

pkgver() {
    db_npm_latest pyright
}

makedepends=(
    npm
)

depends=(
    nodejs
)

package() {
    npm install -g --prefix "${tmp}" pyright@"${pkgver}"

    mkdir -p "${pkg}/opt/pyright"
    cp -lR "${tmp}/." "${pkg}/opt/pyright/"

    mkdir -p "${pkg}/usr/bin"
    db_node_bin_script /opt/pyright pyright > "${pkg}/usr/bin/pyright"
    db_node_bin_script /opt/pyright pyright-langserver > "${pkg}/usr/bin/pyright-langserver"
    chmod +x "${pkg}/usr/bin/pyright" "${pkg}/usr/bin/pyright-langserver"
}

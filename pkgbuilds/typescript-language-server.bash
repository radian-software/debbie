pkgdesc="Language Server Protocol implementation for TypeScript wrapping tsserver"

pkgver() {
    db_npm_latest typescript-language-server
}

makedepends=(
    npm
)

depends=(
    nodejs
)

package() {
    npm install -g --prefix "${tmp}" typescript-language-server@"${pkgver}"

    mkdir -p "${pkg}/opt/typescript-language-server"
    cp -lR "${tmp}/." "${pkg}/opt/typescript-language-server/"

    mkdir -p "${pkg}/usr/bin"
    db_node_bin_script /opt/typescript-language-server typescript-language-server > "${pkg}/usr/bin/typescript-language-server"
    chmod +x "${pkg}/usr/bin/typescript-language-server"
}

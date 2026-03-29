pkgdesc="The command-line interface for Vercel"

pkgver() {
    db_npm_latest vercel
}

makedepends=(
    npm
)

depends=(
    nodejs
)

package() {
    npm install -g --prefix "${tmp}" vercel@"${pkgver}"

    mkdir -p "${pkg}/opt/vercel"
    cp -lR "${tmp}/." "${pkg}/opt/vercel/"

    mkdir -p "${pkg}/usr/bin"
    db_node_bin_script /opt/vercel vercel > "${pkg}/usr/bin/vercel"
    chmod +x "${pkg}/usr/bin/vercel"
}

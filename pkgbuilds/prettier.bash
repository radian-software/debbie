pkgdesc="An opinionated code formatter for JS, JSON, CSS, YAML and much more"

pkgver() {
    db_npm_latest prettier
}

makedepends=(
    npm
)

depends=(
    nodejs
)

package() {
    npm install -g --prefix "${tmp}" prettier@"${pkgver}"

    mkdir -p "${pkg}/opt/prettier"
    cp -lR "${tmp}/." "${pkg}/opt/prettier/"

    mkdir -p "${pkg}/usr/bin"
    db_node_bin_script /opt/prettier prettier > "${pkg}/usr/bin/prettier"
    chmod +x "${pkg}/usr/bin/prettier"
}

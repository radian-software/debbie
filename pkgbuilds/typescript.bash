pkgdesc="TypeScript compiler"

pkgver() {
    db_npm_latest typescript
}

makedepends=(
    npm
)

depends=(
    nodejs
)

package() {
    npm install -g --prefix "${tmp}" typescript@"${pkgver}"

    mkdir -p "${pkg}/opt/typescript"
    cp -lR "${tmp}/." "${pkg}/opt/typescript/"

    mkdir -p "${pkg}/usr/bin"
    for bin in tsc tsserver; do
        ln -s "/opt/typescript/lib/node_modules/typescript/bin/${bin}" "${pkg}/usr/bin/${bin}"
    done
}

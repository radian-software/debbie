pkgdesc="Generate markdown TOC (table of contents)"

pkgver() {
    db_npm_latest markdown-toc
}

makedepends=(
    nodejs  # from nodesource
)

depends=(
    nodejs
)

package() {
    npm install -g --prefix "${tmp}" markdown-toc@"${pkgver}"

    mkdir -p "${pkg}/opt/markdown-toc"
    cp -lR "${tmp}/." "${pkg}/opt/markdown-toc/"

    mkdir -p "${pkg}/usr/bin"
    db_node_bin_script /opt/markdown-toc markdown-toc > "${pkg}/usr/bin/markdown-toc"
    chmod +x "${pkg}/usr/bin/markdown-toc"
}

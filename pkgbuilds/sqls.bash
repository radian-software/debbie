pkgdesc="SQL language server written in Go"

pkgver() {
    db_github_latest sqls-server/sqls
}

makedepends=(
    golang
)

package() {
    GO111MODULE=on GOPATH="${tmp}" go install -v "github.com/sqls-server/sqls@v${pkgver}"

    mkdir -p "${pkg}/usr/bin"
    ln "${tmp}/bin/sqls" "${pkg}/usr/bin/"
}

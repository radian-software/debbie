pkgdesc="Language server for Go programming language"

pkgver() {
    curl -fsSL https://api.github.com/repos/golang/tools/releases | jq 'map(.name) | .[]' -r | grep 'gopls[@/]' | sed -E 's#gopls[@/]v##' | sort -V | tail -n1 | echo "2:$(cat)"
}

makedepends=(
    golang
)

package() {
    GO111MODULE=on GOPATH="${tmp}" go install -v "golang.org/x/tools/gopls/...@v${pkgver#*:}"

    mkdir -p "${pkg}/usr/bin"
    ln "${tmp}/bin/gopls" "${pkg}/usr/bin/"
}

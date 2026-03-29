pkgdesc="Kotlin code completion, diagnostics and more for any editor/IDE using the Language Server Protocol"

pkgver() {
    db_github_latest fwcd/kotlin-language-server
}

source=(
    "server.zip::https://github.com/fwcd/kotlin-language-server/releases/download/${pkgver}/server.zip"
)

depends=(
    java-runtime
)

package() {
    mkdir -p "${pkg}/opt/kotlin-language-server"
    cp -lR "${src}/server/." "${pkg}/opt/kotlin-language-server/"

    mkdir -p "${pkg}/usr/bin"
    ln -s /opt/kotlin-language-server/bin/kotlin-language-server "${pkg}/usr/bin/"
}

pkgdesc="A full-featured BDD unit testing framework for bash, ksh, zsh, dash and all POSIX shells"

pkgver() {
    db_github_latest shellspec/shellspec
}

source=(
    "shellspec.tar.gz::https://github.com/shellspec/shellspec/releases/download/${pkgver}/shellspec-dist.tar.gz"
)

package() {
    mkdir -p "${pkg}/opt/shellspec"
    cp -lR "${src}/shellspec/." "${pkg}/opt/shellspec/"

    mkdir -p "${pkg}/usr/bin"
    ln -s /opt/shellspec/shellspec "${pkg}/usr/bin/"
}

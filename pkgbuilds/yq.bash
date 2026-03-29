pkgdesc="Portable command-line YAML processor"

pkgver() {
    db_github_latest mikefarah/yq
}

source=(
    "yq::https://github.com/mikefarah/yq/releases/download/v${pkgver}/yq_linux_amd64"
)

package() {
    chmod +x "${src}/yq"
    mkdir -p "${pkg}/usr/bin"
    ln "${src}/yq" "${pkg}/usr/bin/"
}

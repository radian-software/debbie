pkgdesc="Run your full stack apps and databases all over the world"

pkgver() {
    db_github_latest superfly/flyctl
}

source=(
    "flyctl.tar.gz::https://github.com/superfly/flyctl/releases/download/v${pkgver}/flyctl_${pkgver}_Linux_x86_64.tar.gz"
)

package() {
    mkdir -p "${pkg}/usr/bin"
    ln "${src}/flyctl/flyctl" "${pkg}/usr/bin/"
}

pkgdesc="The official command line interface for the DigitalOcean API"

pkgver() {
    db_github_latest digitalocean/doctl
}

source=(
    "doctl.tar.gz::https://github.com/digitalocean/doctl/releases/download/v${pkgver}/doctl-${pkgver}-linux-amd64.tar.gz"
)

package() {
    mkdir -p "${pkg}/usr/bin"
    ln "${src}/doctl/doctl" "${pkg}/usr/bin/"
}

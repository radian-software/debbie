pkgdesc="Deploy and run Kubernetes workloads at any scale on any infrastructure"

pkgver() {
    curl -fsSL https://docs.k0sproject.io/stable.txt | sed 's/^v//'
}

source=(
    "k0s::https://github.com/k0sproject/k0s/releases/download/v${pkgver}/k0s-v${pkgver}-amd64"
)

package() {
    chmod +x "${src}/k0s"
    mkdir -p "${pkg}/usr/bin"
    ln "${src}/k0s" "${pkg}/usr/bin/"
}

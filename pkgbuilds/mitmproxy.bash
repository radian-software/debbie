pkgdesc="SSL-capable man-in-the-middle HTTP proxy"

pkgver() {
    curl -fsSL https://downloads.mitmproxy.org/list | grep -Eo '<Prefix>[^/]+' | grep -Eo '[0-9.]+' | sort -V | tail -n1
}

source=(
    "mitmproxy.tar.gz::https://downloads.mitmproxy.org/${pkgver}/mitmproxy-${pkgver}-linux-x86_64.tar.gz"
)

package() {
    mkdir -p "${pkg}/usr/bin"
    ln "${src}/mitmproxy"/* "${pkg}/usr/bin/"
}

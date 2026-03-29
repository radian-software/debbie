pkgver() {
    db_github_latest vi/websocat
}

source=(
    "websocat::https://github.com/vi/websocat/releases/download/v${pkgver}/websocat.x86_64-unknown-linux-musl"
)

package() {
    mkdir -p "${pkg}/usr/bin"
    cp "${src}/websocat" "${pkg}/usr/bin/"
    chmod +x "${pkg}/usr/bin/websocat"
}

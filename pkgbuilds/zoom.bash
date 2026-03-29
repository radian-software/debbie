pkgver() {
    https --ignore-stdin --headers zoom.us/client/latest/zoom_amd64.deb | grep -i location: | grep -Eo '/[0-9.]+/' | tr -d /
}

source=(
    "zoom.deb::https://cdn.zoom.us/prod/${pkgver}/zoom_amd64.deb"
)

package() {
    dpkg-deb -R "${src}/zoom.deb" "${pkg}"
}

pkgdesc="Jailbreak for A8 through A11, T2 devices, on iOS/iPadOS/tvOS 15.0, bridgeOS 5.0 and higher"

pkgver() {
    db_github_latest palera1n/palera1n
}

source=(
    "palera1n.deb::https://github.com/palera1n/palera1n/releases/download/v${pkgver}/palera1n_amd64.deb"
)

package() {
    dpkg-deb -R "${src}/palera1n.deb" "${pkg}"
}

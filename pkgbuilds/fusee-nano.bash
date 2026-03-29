pkgdesc="A minimalist re-implementation of the Fusée Gelée exploit"

pkgver() {
    db_github_latest DefenderOfHyrule/fusee-nano
}

source=(
    "fusee-nano::https://github.com/DefenderOfHyrule/fusee-nano/releases/download/v${pkgver}/fusee-nano"
)

package() {
    mkdir -p "${pkg}/usr/bin"
    cp "${src}/fusee-nano" "${pkg}/usr/bin/"
    chmod +x "${pkg}/usr/bin/fusee-nano"
}

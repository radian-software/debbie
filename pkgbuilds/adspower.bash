pkgdesc="Downloader of videos from YouTube and other sites"

pkgver() {
    curl -fsSL https://www.adspower.com/download | grep -Eo '[0-9.]+-x64.deb' | db_sponge sort -V | tail -n1 | sed 's/-.*//'
}

source=(
    "adspower.deb::https://version.adspower.net/software/linux-x64-global/AdsPower-Global-${pkgver}-x64.deb"
)

package() {
    dpkg-deb -R "${src}/adspower.deb" "${pkg}"
}

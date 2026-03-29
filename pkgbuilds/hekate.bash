pkgdesc="A GUI based Nintendo Switch Bootloader"

pkgver() {
    db_github_latest ctcaer/hekate
}

source=(
    "hekate.zip::https://github.com/CTCaer/hekate/releases/download/v${pkgver}/hekate_ctcaer_${pkgver}_Nyx_1.8.0.zip"
)

package() {
    mkdir -p "${pkg}/usr/share/switch"
    ln "${src}/hekate/hekate_ctcaer_${pkgver}.bin" "${pkg}/usr/share/switch/hekate.bin"
}

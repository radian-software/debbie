pkgver() {
    curl -fsSL 'https://support.brother.com/g/b/downloadlist.aspx?c=us&lang=en&prod=hll3210cw_us_eu_as&os=128' | grep -A10 'Linux printer driver' | grep -o '([0-9.-]*)' | tr -d '()'
}

source=(
    "hll3210cwpdrv.deb::https://download.brother.com/welcome/dlf103923/hll3210cwpdrv-${pkgver}.i386.deb"
)

package() {
    dpkg-deb -R "${src}/hll3210cwpdrv.deb" "${pkg}"
}

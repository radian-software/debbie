pkgdesc="Client software for MEGA cloud storage file sync"

pkgver() {
    curl -fsSL https://mega.nz/linux/repo/xUbuntu_22.04/Sources.gz | gunzip | sponge | sed -n '/^Package: megasync/,/^$/p' | grep '^Version:' | awk '{print $2}'
}

source=(
    "megasync.deb::https://mega.nz/linux/repo/xUbuntu_22.04/amd64/megasync_${pkgver}_amd64.deb"
)

package() {
    dpkg-deb -R "${src}/megasync.deb" "${pkg}"
    sed -i '1,/gpg --dearmor/d' "${pkg}/DEBIAN/postinst"
}

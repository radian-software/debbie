pkgdesc="APT repository for multimedia from Rob Savoury"

pkgver() {
    echo "4-${osnum}"
}

source=(
    "multimedia.gpg::https://keyserver.ubuntu.com/pks/lookup?op=get&search=0xe996735927e427a733bb653e374c7797fb006459"
)

package() {
    mkdir -p "${pkg}/usr/share/keyrings"
    gpg --dearmor < "${src}/multimedia.gpg" -o "${pkg}/usr/share/keyrings/savoury-multimedia.gpg"

    mkdir -p "${pkg}/etc/apt/sources.list.d"
    tee <<EOF >"${pkg}/etc/apt/sources.list.d/savoury-multimedia.list"
deb [signed-by=/usr/share/keyrings/savoury-multimedia.gpg] https://ppa.launchpadcontent.net/savoury1/multimedia/ubuntu/ ${osrel} main
EOF
}

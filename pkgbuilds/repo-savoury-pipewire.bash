pkgdesc="APT repository for newer Pipewire from Rob Savoury"

pkgver() {
    echo "1-${osnum}"
}

source=(
    "pipewire.gpg::https://keyserver.ubuntu.com/pks/lookup?op=get&search=0xe996735927e427a733bb653e374c7797fb006459"
)

package() {
    mkdir -p "${pkg}/usr/share/keyrings"
    gpg --dearmor < "${src}/pipewire.gpg" -o "${pkg}/usr/share/keyrings/savoury-pipewire.gpg"

    mkdir -p "${pkg}/etc/apt/sources.list.d"
    tee <<EOF >"${pkg}/etc/apt/sources.list.d/savoury-pipewire.list"
deb [signed-by=/usr/share/keyrings/savoury-pipewire.gpg] https://ppa.launchpadcontent.net/savoury1/pipewire/ubuntu/ ${osrel} main
EOF
}

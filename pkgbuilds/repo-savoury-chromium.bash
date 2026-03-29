pkgdesc="APT repository for Chromium from Rob Savoury"

pkgver() {
    echo "3-${osnum}"
}

source=(
    "chromium.gpg::https://keyserver.ubuntu.com/pks/lookup?op=get&search=0xe996735927e427a733bb653e374c7797fb006459"
)

depends=(
    repo-savoury-pipewire
)

package() {
    mkdir -p "${pkg}/usr/share/keyrings"
    gpg --dearmor < "${src}/chromium.gpg" -o "${pkg}/usr/share/keyrings/savoury-chromium.gpg"

    mkdir -p "${pkg}/etc/apt/sources.list.d"
    tee <<EOF >"${pkg}/etc/apt/sources.list.d/savoury-chromium.list"
deb [signed-by=/usr/share/keyrings/savoury-chromium.gpg] https://ppa.launchpadcontent.net/savoury1/chromium/ubuntu/ ${osrel} main
EOF
}

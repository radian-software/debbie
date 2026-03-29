pkgdesc="APT repository for ffmpeg6 from Rob Savoury"

pkgver() {
    echo "4-${osnum}"
}

source=(
    "ffmpeg6.gpg::https://keyserver.ubuntu.com/pks/lookup?op=get&search=0xe996735927e427a733bb653e374c7797fb006459"
)

depends=(
    repo-savoury-ffmpeg
    repo-savoury-ffmpeg4
    repo-savoury-multimedia
)

package() {
    mkdir -p "${pkg}/usr/share/keyrings"
    gpg --dearmor < "${src}/ffmpeg6.gpg" -o "${pkg}/usr/share/keyrings/savoury-ffmpeg6.gpg"

    mkdir -p "${pkg}/etc/apt/sources.list.d"
    tee <<EOF >"${pkg}/etc/apt/sources.list.d/savoury-ffmpeg6.list"
deb [signed-by=/usr/share/keyrings/savoury-ffmpeg6.gpg] https://ppa.launchpadcontent.net/savoury1/ffmpeg6/ubuntu/ ${osrel} main
EOF
}

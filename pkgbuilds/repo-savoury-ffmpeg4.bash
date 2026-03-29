pkgdesc="APT repository for ffmpeg4 from Rob Savoury"

pkgver() {
    echo "6-${osnum}"
}

source=(
    "ffmpeg4.gpg::https://keyserver.ubuntu.com/pks/lookup?op=get&search=0xe996735927e427a733bb653e374c7797fb006459"
)

depends=(
    repo-savoury-ffmpeg
    repo-savoury-multimedia
)

package() {
    mkdir -p "${pkg}/usr/share/keyrings"
    gpg --dearmor < "${src}/ffmpeg4.gpg" -o "${pkg}/usr/share/keyrings/savoury-ffmpeg4.gpg"

    mkdir -p "${pkg}/etc/apt/sources.list.d"
    tee <<EOF >"${pkg}/etc/apt/sources.list.d/savoury-ffmpeg4.list"
deb [signed-by=/usr/share/keyrings/savoury-ffmpeg4.gpg] https://ppa.launchpadcontent.net/savoury1/ffmpeg4/ubuntu/ ${osrel} main
EOF
}

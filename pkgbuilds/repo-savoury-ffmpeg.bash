pkgdesc="APT repository for ffmpeg (subscribers only) from Rob Savoury"

pkgver() {
    echo "5-${osnum}"
}

source=(
    "ffmpeg.gpg::https://keyserver.ubuntu.com/pks/lookup?op=get&search=0xe996735927e427a733bb653e374c7797fb006459"
)

package() {
    mkdir -p "${pkg}/usr/share/keyrings"
    gpg --dearmor < "${src}/ffmpeg.gpg" -o "${pkg}/usr/share/keyrings/savoury-ffmpeg.gpg"

    mkdir -p "${pkg}/etc/apt/sources.list.d"
    tee <<EOF >"${pkg}/etc/apt/sources.list.d/savoury-ffmpeg.list"
deb [signed-by=/usr/share/keyrings/savoury-ffmpeg.gpg] https://private-ppa.launchpadcontent.net/savoury1/ffmpeg/ubuntu ${osrel} main
deb-src [signed-by=/usr/share/keyrings/savoury-ffmpeg.gpg] https://private-ppa.launchpadcontent.net/savoury1/ffmpeg/ubuntu ${osrel} main
EOF

    mkdir -p "${pkg}/etc/apt/auth.conf.d"
    tee <<EOF >"${pkg}/etc/apt/auth.conf.d/savoury-ffmpeg.conf"
machine private-ppa.launchpadcontent.net/savoury1/ffmpeg/ubuntu
login yournamehere
password yourpasswordhere
EOF
    chmod o-r "${pkg}/etc/apt/auth.conf.d/savoury-ffmpeg.conf"
}

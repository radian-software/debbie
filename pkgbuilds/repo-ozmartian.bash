pkgdesc="APT repository for ozmartian VidCutter PPA"

pkgver() {
    echo "3-${osnum}"
}

source=(
    "ozmartian.gpg::https://keyserver.ubuntu.com/pks/lookup?op=get&search=0xC2FA7C8EF5B0D10DCCE1ED2D9BCA8B4F51A082C4"
)

package() {
    mkdir -p "${pkg}/usr/share/keyrings"
    gpg --dearmor < "${src}/ozmartian.gpg" -o "${pkg}/usr/share/keyrings/ozmartian.gpg"

    mkdir -p "${pkg}/etc/apt/sources.list.d"
    tee <<EOF >"${pkg}/etc/apt/sources.list.d/ozmartian.list"
deb [arch=amd64 signed-by=/usr/share/keyrings/ozmartian.gpg] https://ppa.launchpadcontent.net/ozmartian/apps/ubuntu/ ${osrel} main
EOF
}

pkgdesc="APT repository for Firefox, to avoid snap dependency"

pkgver() {
    echo "5-${osnum}"
}

source=(
    "firefox.gpg::https://keyserver.ubuntu.com/pks/lookup?op=get&search=0x738beb9321d1aaec13ea9391aebdf4819be21867"
)

package() {
    mkdir -p "${pkg}/usr/share/keyrings"
    gpg --dearmor < "${src}/firefox.gpg" -o "${pkg}/usr/share/keyrings/firefox.gpg"

    mkdir -p "${pkg}/etc/apt/sources.list.d"
    tee <<EOF >"${pkg}/etc/apt/sources.list.d/firefox.list"
deb [arch=amd64 signed-by=/usr/share/keyrings/firefox.gpg] https://ppa.launchpadcontent.net/mozillateam/ppa/ubuntu/ ${osrel} main
EOF

    mkdir -p "${pkg}/etc/apt/preferences.d"
    tee <<"EOF" >"${pkg}/etc/apt/preferences.d/firefox"
Package: *
Pin: release o=LP-PPA-mozillateam
Pin-Priority: 1001
EOF
}

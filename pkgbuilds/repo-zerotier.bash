pkgdesc="APT repository for Zerotier CLI"

pkgver() {
    date +%Y-%m
}

source=(
    "zerotier.gpg::https://github.com/zerotier/ZeroTierOne/raw/dev/doc/contact%40zerotier.com.gpg"
)

package() {
    mkdir -p "${pkg}/usr/share/keyrings"
    gpg --dearmor < "${src}/zerotier.gpg" -o "${pkg}/usr/share/keyrings/zerotier.gpg"

    mkdir -p "${pkg}/etc/apt/sources.list.d"
    tee <<EOF >"${pkg}/etc/apt/sources.list.d/zerotier.list"
deb [arch=amd64 signed-by=/usr/share/keyrings/zerotier.gpg] https://download.zerotier.com/debian/${osrel} ${osrel} main
EOF
}

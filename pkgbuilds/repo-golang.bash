pkgdesc="APT repository for newer versions of Golang"

pkgver() {
    echo 1
}

source=(
    "golang.gpg::https://keyserver.ubuntu.com/pks/lookup?op=get&search=0x876B22BA887CA91614B5323FC631127F87FA12D1"
)

package() {
    mkdir -p "${pkg}/usr/share/keyrings"
    gpg --dearmor < "${src}/golang.gpg" -o "${pkg}/usr/share/keyrings/golang.gpg"

    mkdir -p "${pkg}/etc/apt/sources.list.d"
    tee <<EOF >"${pkg}/etc/apt/sources.list.d/golang.list"
deb [arch=amd64 signed-by=/usr/share/keyrings/golang.gpg] https://ppa.launchpadcontent.net/longsleep/golang-backports/ubuntu ${osrel} main
EOF
}

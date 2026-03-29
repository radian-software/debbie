pkgdesc="APT repository for Yarn"

pkgver() {
    date +%Y-%m
}

source=(
    "yarn.gpg::https://dl.yarnpkg.com/debian/pubkey.gpg"
)

package() {
    mkdir -p "${pkg}/usr/share/keyrings"
    gpg --dearmor < "${src}/yarn.gpg" -o "${pkg}/usr/share/keyrings/yarn.gpg"

    mkdir -p "${pkg}/etc/apt/sources.list.d"
    tee <<"EOF" >"${pkg}/etc/apt/sources.list.d/yarn.list"
deb [arch=amd64 signed-by=/usr/share/keyrings/yarn.gpg] https://dl.yarnpkg.com/debian/ stable main
EOF
}

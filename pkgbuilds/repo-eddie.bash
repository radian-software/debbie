pkgdesc="APT repository for Eddie IVPN client"

pkgver() {
    date +%Y-%m
}

source=(
    "eddie.gpg::https://eddie.website/repository/keys/eddie_maintainer_gpg.key"
)

package() {
    mkdir -p "${pkg}/usr/share/keyrings"
    gpg --dearmor < "${src}/eddie.gpg" -o "${pkg}/usr/share/keyrings/eddie.gpg"

    mkdir -p "${pkg}/etc/apt/sources.list.d"
    tee <<"EOF" >"${pkg}/etc/apt/sources.list.d/eddie.list"
deb [signed-by=/usr/share/keyrings/eddie.gpg] https://eddie.website/repository/apt stable main
EOF
}

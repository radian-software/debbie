pkgdesc="APT repository for HashiCorp software"

pkgver() {
    date +%Y-%m
}

source=(
    "hashicorp.gpg::https://apt.releases.hashicorp.com/gpg"
)

package() {
    mkdir -p "${pkg}/usr/share/keyrings"
    gpg --dearmor < "${src}/hashicorp.gpg" -o "${pkg}/usr/share/keyrings/hashicorp.gpg"

    mkdir -p "${pkg}/etc/apt/sources.list.d"
    tee <<EOF >"${pkg}/etc/apt/sources.list.d/hashicorp.list"
deb [signed-by=/usr/share/keyrings/hashicorp.gpg] https://apt.releases.hashicorp.com ${osrel} main
EOF
}

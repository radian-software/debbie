pkgdesc="APT repository for Node.js from Nodesource"

pkgver() {
    echo "20-$(date +%Y-%m)"
}

source=(
    "nodesource.gpg::https://deb.nodesource.com/gpgkey/nodesource-repo.gpg.key"
)

package() {
    mkdir -p "${pkg}/usr/share/keyrings"
    gpg --dearmor < "${src}/nodesource.gpg" -o "${pkg}/usr/share/keyrings/nodesource.gpg"

    mkdir -p "${pkg}/etc/apt/sources.list.d"
    tee <<EOF >"${pkg}/etc/apt/sources.list.d/nodesource.list"
deb [arch=amd64 signed-by=/usr/share/keyrings/nodesource.gpg] https://deb.nodesource.com/node_${pkgver%%-*}.x nodistro main
EOF
}

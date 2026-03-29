pkgdesc="APT repository for Caddy web server"

pkgver() {
    date +%Y-%m
}

source=(
    "caddy.gpg::https://dl.cloudsmith.io/public/caddy/stable/gpg.key"
)

package() {
    mkdir -p "${pkg}/usr/share/keyrings"
    gpg --dearmor < "${src}/caddy.gpg" -o "${pkg}/usr/share/keyrings/caddy.gpg"

    mkdir -p "${pkg}/etc/apt/sources.list.d"
    tee <<"EOF" >"${pkg}/etc/apt/sources.list.d/caddy.list"
deb [signed-by=/usr/share/keyrings/caddy.gpg] https://dl.cloudsmith.io/public/caddy/stable/deb/debian any-version main
EOF
}

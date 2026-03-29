pkgdesc="APT repository for Signal messaging client"

pkgver() {
    date +%Y-%m
}

source=(
    "signal.gpg::https://updates.signal.org/desktop/apt/keys.asc"
)

package() {
    mkdir -p "${pkg}/usr/share/keyrings"
    gpg --dearmor < "${src}/signal.gpg" -o "${pkg}/usr/share/keyrings/signal.gpg"

    mkdir -p "${pkg}/etc/apt/sources.list.d"
    tee <<"EOF" >"${pkg}/etc/apt/sources.list.d/signal.list"
deb [arch=amd64 signed-by=/usr/share/keyrings/signal.gpg] https://updates.signal.org/desktop/apt xenial main
EOF
}

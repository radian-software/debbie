pkgdesc="APT repository for Makedeb"

pkgver() {
    date +%Y-%m
}

source=(
    "makedeb.pub::https://proget.makedeb.org/debian-feeds/makedeb.pub"
)

package() {
    mkdir -p "${pkg}/usr/share/keyrings"
    gpg --dearmor < "${src}/makedeb.pub" > "${pkg}/usr/share/keyrings/makedeb.gpg"

    mkdir -p "${pkg}/etc/apt/sources.list.d"
    tee <<"EOF" >"${pkg}/etc/apt/sources.list.d/makedeb.list"
deb [arch=all signed-by=/usr/share/keyrings/makedeb.gpg] https://proget.makedeb.org/ makedeb main
EOF
}

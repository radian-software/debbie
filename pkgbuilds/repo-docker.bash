pkgdesc="APT repository for Docker"

pkgver() {
    echo "$(date +%Y-%m)-${osnum}"
}

source=(
    "docker.gpg::https://download.docker.com/linux/ubuntu/gpg"
)

package() {
    mkdir -p "${pkg}/usr/share/keyrings"
    gpg --dearmor < "${src}/docker.gpg" -o "${pkg}/usr/share/keyrings/docker.gpg"

    mkdir -p "${pkg}/etc/apt/sources.list.d"
    tee <<EOF >"${pkg}/etc/apt/sources.list.d/docker.list"
deb [arch=amd64 signed-by=/usr/share/keyrings/docker.gpg] https://download.docker.com/linux/ubuntu ${osrel} stable
EOF
}

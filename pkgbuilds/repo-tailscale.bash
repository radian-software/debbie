pkgdesc="APT repository for Tailscale"

pkgver() {
    echo "$(date +%Y-%m)-${osnum}"
}

source=(
    "tailscale.gpg::https://pkgs.tailscale.com/stable/ubuntu/${osrel}.noarmor.gpg"
)

package() {
    mkdir -p "${pkg}/usr/share/keyrings"
    gpg --dearmor < "${src}/tailscale.gpg" -o "${pkg}/usr/share/keyrings/tailscale.gpg"

    mkdir -p "${pkg}/etc/apt/sources.list.d"
    tee <<EOF >"${pkg}/etc/apt/sources.list.d/tailscale.list"
deb [signed-by=/usr/share/keyrings/tailscale.gpg] https://pkgs.tailscale.com/stable/ubuntu ${osrel} main
EOF
}

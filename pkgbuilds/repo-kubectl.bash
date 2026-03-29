pkgdesc="APT repository for kubectl"

pkgver() {
    curl -fsSL "https://api.github.com/repos/kubernetes/kubernetes/releases?per_page=100" | jq '.[].tag_name' -r | grep -Fv -- - | db_sponge sort -V | tail -n1 | grep -Eo '[0-9]+\.[0-9]+'
}

source=(
    "kubernetes.gpg::https://pkgs.k8s.io/core:/stable:/v${pkgver}/deb/Release.key"
)

package() {
    mkdir -p "${pkg}/usr/share/keyrings"
    gpg --dearmor < "${src}/kubernetes.gpg" -o "${pkg}/usr/share/keyrings/kubernetes.gpg"

    mkdir -p "${pkg}/etc/apt/sources.list.d"
    tee <<EOF >"${pkg}/etc/apt/sources.list.d/kubernetes.list"
deb [signed-by=/usr/share/keyrings/kubernetes.gpg] https://pkgs.k8s.io/core:/stable:/v${pkgver}/deb/ /
EOF
}

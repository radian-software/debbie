pkgdesc="APT repository for Helm, a Kubernetes package manager"

pkgver() {
    date +%Y-%m
}

source=(
    "helm.gpg::https://baltocdn.com/helm/signing.asc"
)

package() {
    mkdir -p "${pkg}/usr/share/keyrings"
    gpg --dearmor < "${src}/helm.gpg" -o "${pkg}/usr/share/keyrings/helm.gpg"

    mkdir -p "${pkg}/etc/apt/sources.list.d"
    tee <<"EOF" >"${pkg}/etc/apt/sources.list.d/helm.list"
deb [arch=amd64 signed-by=/usr/share/keyrings/helm.gpg] https://baltocdn.com/helm/stable/debian/ all main
EOF
}

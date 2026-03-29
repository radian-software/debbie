pkgver() {
    db_github_latest smallstep/cli
}

source=(
    "step.deb::https://github.com/smallstep/cli/releases/download/v${pkgver}/step-cli_amd64.deb"
)

package() {
    dpkg-deb -R "${src}/step.deb" "${pkg}"
}

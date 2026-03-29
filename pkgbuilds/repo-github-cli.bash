pkgdesc="APT repository for GitHub CLI"

pkgver() {
    date +%Y-%m
}

source=(
    "github-cli.gpg::https://cli.github.com/packages/githubcli-archive-keyring.gpg"
)

package() {
    mkdir -p "${pkg}/usr/share/keyrings"
    ln "${src}/github-cli.gpg" "${pkg}/usr/share/keyrings/github-cli.gpg"

    mkdir -p "${pkg}/etc/apt/sources.list.d"
    tee <<"EOF" >"${pkg}/etc/apt/sources.list.d/github-cli.list"
deb [arch=amd64 signed-by=/usr/share/keyrings/github-cli.gpg] https://cli.github.com/packages stable main
EOF
}

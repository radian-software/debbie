pkgdesc="Private and flexible writing app using Markdown format"

pkgver() {
    db_github_latest obsidianmd/obsidian-releases
}

source=(
    "obsidian.deb::https://github.com/obsidianmd/obsidian-releases/releases/download/v${pkgver}/obsidian_${pkgver}_amd64.deb"
)

package() {
    dpkg-deb -R "${src}/obsidian.deb" "${pkg}"
}

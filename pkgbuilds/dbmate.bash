pkgdesc="A lightweight, framework-agnostic database migration tool"

pkgver() {
    db_github_latest amacneil/dbmate
}

source=(
    "dbmate::https://github.com/amacneil/dbmate/releases/download/v${pkgver}/dbmate-linux-amd64"
)

package() {
    mkdir -p "${pkg}/usr/bin"
    cp "${src}/dbmate" "${pkg}/usr/bin/"
    chmod +x "${pkg}/usr/bin/dbmate"
}

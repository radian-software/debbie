pkgdesc="A hassle-free Python experience"

pkgver() {
    db_github_latest astral-sh/rye
}

source=(
    "rye.gz::https://github.com/astral-sh/rye/releases/download/${pkgver}/rye-x86_64-linux.gz"
)

package() {
    mkdir -p "${pkg}/opt/rye/bin"
    cp "${src}/rye" "${pkg}/opt/rye/bin/"
    chmod +x "${pkg}/opt/rye/bin/rye"

    mkdir -p "${pkg}/usr/bin"
    cat <<"EOF" > "${pkg}/usr/bin/rye"
#!/bin/sh
export RYE_NO_AUTO_INSTALL=1
exec /opt/rye/bin/rye "$@"
EOF
    chmod +x "${pkg}/usr/bin/rye"
}

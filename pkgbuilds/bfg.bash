pkgdesc="Removes large or troublesome blobs like git-filter-branch does, but faster"

pkgver() {
    db_github_latest rtyley/bfg-repo-cleaner
}

source=(
    "bfg.jar::https://repo1.maven.org/maven2/com/madgag/bfg/${pkgver}/bfg-${pkgver}.jar"
)

depends=(
    git
    java-runtime
)

package() {
    mkdir -p "${pkg}/opt/bfg"
    ln "${src}/bfg.jar" "${pkg}/opt/bfg/"
    mkdir -p "${pkg}/usr/bin"
    cat <<"EOF" > "${pkg}/usr/bin/bfg"
#!/usr/bin/env bash
exec java -jar /opt/bfg/bfg.jar "$@"
EOF
    chmod +x "${pkg}/usr/bin/bfg"
}

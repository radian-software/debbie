pkgdesc="A tool for reverse engineering Android apk files"

pkgver() {
    curl -fsSL https://api.github.com/repos/iBotPeaches/Apktool/releases | jq 'map(select((.prerelease | not) and (.tag_name != "v2.12.0")) | .tag_name) | .[0]' -r | sed 's/^v//'
}

source=(
    "apktool.jar::https://github.com/iBotPeaches/Apktool/releases/download/v${pkgver}/apktool_${pkgver}.jar"
)

depends=(
    java-runtime
)

package() {
    mkdir -p "${pkg}/opt/apktool"
    ln "${src}/apktool.jar" "${pkg}/opt/apktool/"
    mkdir -p "${pkg}/usr/bin"
    cat <<"EOF" > "${pkg}/usr/bin/apktool"
#!/usr/bin/env bash
exec java -jar /opt/apktool/apktool.jar "$@"
EOF
    chmod +x "${pkg}/usr/bin/apktool"
}

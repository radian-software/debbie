pkgdesc="A cli tool that helps signing and zip aligning single or multiple Android application packages (APKs) with either debug or provided release certificates"

pkgver() {
    db_github_latest patrickfav/uber-apk-signer
}

source=(
    "uber-apk-signer.jar::https://github.com/patrickfav/uber-apk-signer/releases/download/v${pkgver}/uber-apk-signer-${pkgver}.jar"
)

depends=(
    java-runtime
)

package() {
    mkdir -p "${pkg}/opt/uber-apk-signer"
    ln "${src}/uber-apk-signer.jar" "${pkg}/opt/uber-apk-signer/"
    mkdir -p "${pkg}/usr/bin"
    cat <<"EOF" > "${pkg}/usr/bin/uber-apk-signer"
#!/usr/bin/env bash
exec java -jar /opt/uber-apk-signer/uber-apk-signer.jar "$@"
EOF
    chmod +x "${pkg}/usr/bin/uber-apk-signer"
}

pkgdesc="OmniSharp server (HTTP, STDIO) based on Roslyn workspaces"

pkgver() {
    db_github_latest OmniSharp/omnisharp-roslyn
}

source=(
    "omnisharp.tar.gz::https://github.com/OmniSharp/omnisharp-roslyn/releases/download/v1.39.13/omnisharp-linux-x64-net6.0.tar.gz"
)

depends=(
    mono-runtime
)

package() {
    mkdir -p "${pkg}/opt/omnisharp"
    cp -lR "${src}/omnisharp/." "${pkg}/opt/omnisharp/"

    mkdir -p "${pkg}/usr/bin"
    cat <<"EOF" > "${pkg}/usr/bin/OmniSharp"
#!/usr/bin/env bash
exec /opt/omnisharp/OmniSharp "$@"
EOF
    chmod +x "${pkg}/usr/bin/OmniSharp"
}

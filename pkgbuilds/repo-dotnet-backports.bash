pkgdesc="APT repository for .NET backports PPA"

pkgver() {
    echo "1-${osnum}"
}

source=(
    "dotnet-backports.gpg::https://keyserver.ubuntu.com/pks/lookup?op=get&search=0x45A3F127159BE9E5017811C62125B164E8E5D3FA"
)

package() {
    mkdir -p "${pkg}/usr/share/keyrings"
    gpg --dearmor < "${src}/dotnet-backports.gpg" -o "${pkg}/usr/share/keyrings/dotnet-backports.gpg"

    mkdir -p "${pkg}/etc/apt/sources.list.d"
    tee <<EOF >"${pkg}/etc/apt/sources.list.d/dotnet-backports.list"
deb [arch=amd64 signed-by=/usr/share/keyrings/dotnet-backports.gpg] https://ppa.launchpadcontent.net/dotnet/backports/ubuntu/ ${osrel} main
EOF
}

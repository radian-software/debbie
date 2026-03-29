pkgver() {
    https --ignore-stdin --headers discord.com/api/download/stable platform==linux format==deb | grep -i location: | grep -Eo '/[0-9.]+/' | tr -d /
}

source=(
    "discord.deb::https://dl.discordapp.net/apps/linux/${pkgver}/discord-${pkgver}.deb"
)

package() {
    dpkg-deb -R "${src}/discord.deb" "${pkg}"
}

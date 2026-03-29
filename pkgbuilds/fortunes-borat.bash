pkgdesc="Cultural Learnings of DevOps for Make Benefit Glorious Teams of Devs and Ops"

pkgver() {
    echo "2"
}

makedepends=(
    fortune-mod
)

depends=(
    fortune-mod
)

source=(
    "devops_borat::https://gist.github.com/textarcana/676ef78b2912d42dbf355a2f728a0ca1/raw/f50d5792496b551c847cc3deb04959daf7dd2638/devops_borat.dat"
)

package() {
    mkdir -p "${pkg}/usr/share/games/fortunes"
    ln "${src}/devops_borat" "${pkg}/usr/share/games/fortunes/devops_borat"

    strfile "${pkg}/usr/share/games/fortunes/devops_borat" "${pkg}/usr/share/games/fortunes/devops_borat.dat"
}

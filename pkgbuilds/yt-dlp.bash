pkgdesc="A feature-rich command-line audio/video downloader"

pkgver() {
    db_github_latest yt-dlp/yt-dlp
}

source=(
    "yt-dlp::https://github.com/yt-dlp/yt-dlp/releases/download/${pkgver}/yt-dlp_linux"
)

depends=(
    deno
)

package() {
    chmod +x "${src}/yt-dlp"
    mkdir -p "${pkg}/usr/bin"
    ln "${src}/yt-dlp" "${pkg}/usr/bin/"
}

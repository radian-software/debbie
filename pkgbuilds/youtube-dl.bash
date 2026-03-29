pkgdesc="Downloader of videos from YouTube and other sites"

pkgver() {
    db_github_latest ytdl-org/ytdl-nightly
}

source=(
    "youtube-dl::https://github.com/ytdl-org/ytdl-nightly/releases/download/${pkgver}/youtube-dl"
)

package() {
    chmod +x "${src}/youtube-dl"
    mkdir -p "${pkg}/usr/bin"
    ln "${src}/youtube-dl" "${pkg}/usr/bin/"
    sed -Ei 's:^#!/usr/bin/env python$:#!/usr/bin/env python3:' "${pkg}/usr/bin/youtube-dl"
}

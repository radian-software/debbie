pkgdesc="Unofficial downloader to GOG.com for Linux users. It uses the same API as the official GOG Galaxy"

pkgver() {
    db_github_latest Sude-/lgogdownloader
}

source=(
    "lgogdownloader.tar.gz::https://github.com/Sude-/lgogdownloader/releases/download/v${pkgver}/lgogdownloader-${pkgver}.tar.gz"
)

makedepends=(
    build-essential libcurl4-openssl-dev libboost-regex-dev
    libjsoncpp-dev librhash-dev libtinyxml2-dev libtidy-dev
    libboost-system-dev libboost-filesystem-dev libboost-program-options-dev
    libboost-date-time-dev libboost-iostreams-dev cmake
    pkg-config zlib1g-dev qtwebengine5-dev ninja-build
)

depends=(
    libcurl4
    librhash0
    libjsoncpp25
    libtidy5deb1
    "libtinyxml2-9 | libtinyxml2-10"
    libboost-regex1.74.0
    libboost-date-time1.74.0
    libboost-system1.74.0
    libboost-filesystem1.74.0
    libboost-program-options1.74.0
    libboost-iostreams1.74.0
    zlib1g
    libqt5webengine5
)

package() {
    cd "${src}/lgogdownloader"
    cmake -B "${tmp}" -DCMAKE_INSTALL_PREFIX="${pkg}/usr" -DCMAKE_BUILD_TYPE=Release -DUSE_QT_GUI=ON -GNinja
    ninja -C"${tmp}" install
}

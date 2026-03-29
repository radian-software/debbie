pkgdesc="Display and control your Android device - client component"

pkgver() {
    db_github_latest Genymobile/scrcpy
}

source=(
    "scrcpy-server::https://github.com/Genymobile/scrcpy/releases/download/v${pkgver}/scrcpy-server-v${pkgver}"
    "scrcpy-client.tar.gz::https://github.com/Genymobile/scrcpy/archive/refs/tags/v${pkgver}.tar.gz"
)

makedepends=(
    gcc git pkg-config meson ninja-build libsdl2-dev
    libavcodec-dev libavdevice-dev libavformat-dev libavutil-dev
    libswresample-dev libusb-1.0-0-dev
)

depends=(
    ffmpeg libsdl2-2.0-0 adb libusb-1.0-0
)

package() {
    mkdir -p "${pkg}/usr/share/scrcpy"
    ln "${src}/scrcpy-server" "${pkg}/usr/share/scrcpy/"

    cp -lR "${src}/scrcpy-client/." ./
    meson setup x --buildtype=release --strip -Db_lto=true -Dprebuilt_server="${src}/scrcpy-server" -Dprefix=/usr
    ninja -Cx
    DESTDIR="${pkg}" ninja -Cx install
}

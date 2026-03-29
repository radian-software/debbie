pkgdesc="Android Debug Bridge"

pkgver() {
    curl -fsSL https://developer.android.com/tools/releases/platform-tools | db_sponge grep '<h4' | head -n1 | grep -Eo '>[0-9.]+' | tr -d '<>' | sed 's/^/2:/'
}

source=(
    "platform-tools.zip::https://dl.google.com/android/repository/platform-tools_r${pkgver#2:}-linux.zip"
)

depends=(
    android-sdk-platform-tools-common
)

package() {
    mkdir -p "${pkg}/usr/bin"
    ln "${src}/platform-tools/adb" "${pkg}/usr/bin/"
}

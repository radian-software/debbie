pkgdesc="A command line tool for flashing an Android device, boot an Android device to fastboot mode, etc"

pkgver() {
    curl -fsSL https://developer.android.com/tools/releases/platform-tools | db_sponge grep '<h4' | head -n1 | grep -Eo '>[0-9.]+' | tr -d '<>' | sed 's/^/2:/'
}

source=(
    "platform-tools.zip::https://dl.google.com/android/repository/platform-tools_r${pkgver#2:}-linux.zip"
)

package() {
    mkdir -p "${pkg}/usr/bin"
    ln "${src}/platform-tools/fastboot" "${pkg}/usr/bin/"
}

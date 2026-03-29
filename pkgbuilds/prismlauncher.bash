pkgdesc="A custom launcher for Minecraft that allows you to easily manage multiple installations of Minecraft at once"

pkgver() {
    db_github_latest PrismLauncher/PrismLauncher
}

source=(
    "prismlauncher.AppImage::https://github.com/PrismLauncher/PrismLauncher/releases/download/${pkgver}/PrismLauncher-Linux-x86_64.AppImage"
)

depends=(
    "libfuse2|libfuse2t64"
)

package() {
    chmod +x "${src}/prismlauncher.AppImage"
    (
        cd "${tmp}"
        "${src}/prismlauncher.AppImage" --appimage-extract
    )

    mkdir -p "${pkg}/usr/bin"
    ln "${src}/prismlauncher.AppImage" "${pkg}/usr/bin/prismlauncher"

    mkdir -p "${pkg}/usr/share/applications"
    cp "${tmp}/squashfs-root/org.prismlauncher.PrismLauncher.desktop" \
       "${pkg}/usr/share/applications/prismlauncher.desktop"
    sed -Ei 's|^Icon=.*|Icon=prismlauncher|' "${pkg}/usr/share/applications/prismlauncher.desktop"

    mkdir -p "${pkg}/usr/share/icons/hicolor/scalable/apps"
    ln "${tmp}/squashfs-root/usr/share/icons/hicolor/scalable/apps/org.prismlauncher.PrismLauncher.svg" \
       "${pkg}/usr/share/icons/hicolor/scalable/apps/prismlauncher.svg"
}

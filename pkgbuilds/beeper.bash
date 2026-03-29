pkgdesc="All your chats in one app"

pkgver() {
    https --ignore-stdin api.beeper.com/desktop/update-feed.json platform==linux | jq .version -r
}

source=(
    "beeper.AppImage::https://beeper-desktop.download.beeper.com/builds/Beeper-${pkgver}-x86_64.AppImage"
)

depends=(
    jq
    libfuse2
)

package() {
    # Make AppImage executable because it is self-extracting so we
    # have to run it.
    chmod +x "${src}/beeper.AppImage"

    # Extract the AppImage into a temporary directory.
    (
        cd "${tmp}"
        "${src}/beeper.AppImage" --appimage-extract
    )

    # Fix the permissions because every directory is set to 700 by
    # AppImage for some reason. We don't install the files from the
    # AppImage into the package, but we need to extract a couple of
    # them for metadata.
    chmod -R go=u,go-w "${tmp}/squashfs-root"

    # Copy the AppImage executable into the package.
    mkdir -p "${pkg}/opt/beeper"
    cp "${src}/beeper.AppImage" "${pkg}/opt/beeper/"

    # Copy the desktop file to make the application launchable from
    # the DE.
    mkdir -p "${pkg}/usr/share/applications"
    cp -T "${tmp}/squashfs-root/beepertexts.desktop" "${pkg}/usr/share/applications/beeper.desktop"

    # Fix the binary path in the desktop file to work outside the
    # AppImage context.
    sed -Ei 's|=AppRun.*|=/usr/bin/beeper|' "${pkg}/usr/share/applications/beeper.desktop"

    # Install a wrapper script to disable auto updates.
    mkdir -p "${pkg}/usr/bin"
    cat <<"EOF" > "${pkg}/usr/bin/beeper"
#!/usr/bin/env bash

# Prevent auto updates one way
mkdir -p ~/.config/BeeperTexts
if [[ ! -s ~/.config/BeeperTexts/config.json ]]; then
    echo '{}' > ~/.config/BeeperTexts/config.json
fi
jq < ~/.config/BeeperTexts/config.json '.auto_update_disabled = true' > ~/.config/BeeperTexts/config.json.tmp
mv ~/.config/BeeperTexts/config.json.tmp ~/.config/BeeperTexts/config.json

# Prevent auto updates another way
mkdir -p ~/.cache
rm -rf ~/.cache/beepertexts-updater
touch ~/.cache/beepertexts-updater

# Prevent duplicate desktop entry
ln -sf /dev/null ~/.local/share/applications/beepertexts.desktop

exec /opt/beeper/beeper.AppImage "$@"
EOF
    chmod +x "${pkg}/usr/bin/beeper"

    # Copy the icons out of the AppImage so that they can be
    # referenced from the desktop file.
    (
        cd "${tmp}/squashfs-root/usr/share/icons"
        find . -type f | while read -r name; do
            mkdir -p "${pkg}/usr/share/icons/$(dirname "${name}")"
            cp "${tmp}/squashfs-root/usr/share/icons/${name}" "${pkg}/usr/share/icons/${name}"
        done
    )

    abi_ver="$(dpkg-query -Wf '${Version}\n' apparmor | grep -Eo '^[0-9]+\.[0-9]+' | head -n1)"
    if ! [[ "${abi_ver}" < "4.0" ]]; then

        # Create an AppArmor configuration file per
        # <https://askubuntu.com/a/1528215>.
        mkdir -p "${pkg}/etc/apparmor.d"
        cat <<EOF > "${pkg}/etc/apparmor.d/beeper"
abi <abi/${abi_ver}>,
include <tunables/global>

profile beeper /opt/beeper/beeper.AppImage flags=(default_allow) {
  userns,
  include if exists <local/beeper>
}
EOF

        # Make sure to reload AppArmor after installation/removal.
        mkdir -p "${pkg}/DEBIAN"
        cat <<"EOF" > "${pkg}/DEBIAN/postinst"
#!/bin/sh
systemctl reload apparmor.service
EOF
        chmod +x "${pkg}/DEBIAN/postinst"
        cp "${pkg}/DEBIAN/postinst" "${pkg}/DEBIAN/postrm"

    fi
}

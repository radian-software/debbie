pkgdesc="Prevent pop-system-updater from being installed"

pkgver() {
    echo "999:999"
}

package() {
    mkdir -p "${pkg}/etc/apt/preferences.d"
    tee <<"EOF" >"${pkg}/etc/apt/preferences.d/pop-system-updater"
Package: pop-system-updater
Pin: release *
Pin-Priority: -1
EOF
}

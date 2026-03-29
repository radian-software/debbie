pkgdesc="Dynamic instrumentation toolkit for developers, reverse-engineers, and security researchers"

pkgver() {
    db_pypi_latest frida-tools
}

makedepends=(
    python3-pip
)

depends=(
    python3
)

package() {
    pip3 install frida-tools=="${pkgver}" --root "${pkg}" --prefix /opt/frida --ignore-installed

    mkdir -p "${pkg}/usr/bin"
    ls "${pkg}/opt/frida/local/bin" | grep frida | while read -r bin; do
        db_python_bin_script /opt/frida "${bin}" </dev/null > "${pkg}/usr/bin/${bin}"
        chmod +x "${pkg}/usr/bin/${bin}"
    done

    # This version is different from the frida-tools version
    frida_version="$(cd "${pkg}/opt/frida/local/lib"/python3*/dist-packages && ls | grep 'frida-.*\.dist-info' | grep -Eo '[0-9.]+[0-9]')"
    mkdir -p "${pkg}/opt/frida/android"

    wget "https://github.com/frida/frida/releases/download/${frida_version}/frida-server-${frida_version}-android-arm64.xz" \
         -O "${pkg}/opt/frida/android/frida-server.xz"
    unxz "${pkg}/opt/frida/android/frida-server.xz"
    chmod +x "${pkg}/opt/frida/android/frida-server"

    wget "https://github.com/frida/frida/releases/download/${frida_version}/frida-gadget-${frida_version}-android-arm64.so.xz" \
         -O "${pkg}/opt/frida/android/frida-gadget.so.xz"
    unxz "${pkg}/opt/frida/android/frida-gadget.so.xz"
}

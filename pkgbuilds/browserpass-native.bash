pkgdesc="Native messaging host for Browserpass extension"

pkgver() {
    db_github_latest browserpass/browserpass-native
}

source=(
    "browserpass.tar.gz::https://github.com/browserpass/browserpass-native/releases/download/v${pkgver}/browserpass-linux64-${pkgver}.tar.gz"
)

makedepends=(
    jq
    moreutils
)

package() {
    (
        cd "${src}/browserpass"

        # The distribution names the binary after the platform and
        # architecture. We don't need that in the installed package,
        # so we rename the binary with a hard link. The Makefile
        # actually supports this naming convention as well, and with
        # less configuration needed, it's just that the distribution
        # doesn't come with the required filename.
        ln -f browserpass-linux64 browserpass

        # Run configure to generate the browser manifests and then
        # install to copy files into the package. We still need to
        # register the manifests in their official locations, but the
        # officially provided Makefile targets do not have the right
        # directory path for Chromium so we do that part ourselves.
        make configure install DESTDIR="${pkg}"

        # Fix the paths so they don't point into the pkg directory.
        find "${pkg}" -name '*.json' | while read fname; do
            jq < "${fname}" '.path = "/usr/bin/browserpass"' | sponge "${fname}"
        done
    )

    # Install the messaging host for Chromium (and Chrome).
    mkdir -p "${pkg}/etc/opt/chrome/native-messaging-hosts"
    ln -sT /usr/lib/browserpass/hosts/chromium/com.github.browserpass.native.json "${pkg}/etc/opt/chrome/native-messaging-hosts/com.github.browserpass.native.json"

    # Install the messaging host for Firefox.
    mkdir -p "${pkg}/usr/lib/mozilla/native-messaging-hosts"
    ln -sT /usr/lib/browserpass/hosts/firefox/com.github.browserpass.native.json "${pkg}/usr/lib/mozilla/native-messaging-hosts/com.github.browserpass.native.json"
}

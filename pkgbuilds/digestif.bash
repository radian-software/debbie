pkgdesc="A code analyzer and Language Server Protocol implementation for [La|Con|Bib]TeX[t] documents"

pkgver() {
    curl -fsSL https://luarocks.org/manifest-5.3 | awk '/^   digestif =/{flag=1;next}/^   [a-z[]/{flag=0}flag' | grep -Eo '[0-9.-]+' | db_sponge sort -V | tail -n1
}

makedepends=(
    liblua5.3-dev
    lua5.3
    luarocks
)

depends=(
    lua5.3
)

package() {
    # Install the Lua package.
    luarocks install digestif --tree="${pkg}/opt/digestif" "${pkgver}"

    # Fix up the binary to not refer to the pkgdir.
    db_strip_file "${pkg}/opt/digestif/bin/digestif"

    # Create a symlink to invoke it.
    mkdir -p "${pkg}/usr/bin"
    ln -s /opt/digestif/bin/digestif "${pkg}/usr/bin/"
}

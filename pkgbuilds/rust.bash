pkgdesc="A language empowering everyone to build reliable and efficient software"

pkgver() {
    db_github_latest rust-lang/rust
}

source=(
    "rust.tar.xz::https://static.rust-lang.org/dist/rust-${pkgver}-x86_64-unknown-linux-gnu.tar.xz"
)

package() {
    mkdir -p "${pkg}/DEBIAN"
    tee <<EOF > "${pkg}/DEBIAN/control"
Provides: cargo (=${pkgver}), rustc (=${pkgver}), rustdoc (=${pkgver}), rustfmt (=${pkgver})
Conflicts: cargo, rustc, rustdoc, rustfmt
Replaces: cargo, rustc, rustdoc, rustfmt
EOF

    cd "${src}/rust"
    ./install.sh --prefix=/usr --destdir="${pkg}"
}

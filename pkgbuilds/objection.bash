pkgdesc="Runtime mobile exploration"

pkgver() {
    db_pypi_latest objection
}

makedepends=(
    python3-pip
)

depends=(
    python3
)

package() {
    pip3 install "objection==${pkgver}" --root "${pkg}" --prefix /opt/objection --ignore-installed

    utils=("${pkg}/opt/objection/local/lib"/python*/dist-packages/objection/utils)
    sed -i 's/.*import check_version.*//'         "${utils}/__init__.py"
    sed -i 's/.*target=check_version.*/    pass/' "${utils}/__init__.py"

    mkdir -p "${pkg}/usr/bin"
    ls "${pkg}/opt/objection/local/bin" | grep objection | while read -r bin; do
        db_python_bin_script_via_envvar /opt/objection "${bin}" </dev/null > "${pkg}/usr/bin/${bin}"
        chmod +x "${pkg}/usr/bin/${bin}"
    done
}

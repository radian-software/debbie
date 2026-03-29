pkgdesc="Opinionated code formatter for c# and XML"

pkgver() {
    db_github_latest belav/csharpier
}

makedepends=(
    dotnet-sdk-8.0
)

package() {
    mkdir -p "${pkg}/opt/csharpier"
    dotnet tool install csharpier --version "${pkgver}" --tool-path "${pkg}/opt/csharpier"

    mkdir -p "${pkg}/usr/bin"
    ln -s /opt/csharpier/csharpier "${pkg}/usr/bin/"
}

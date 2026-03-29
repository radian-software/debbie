pkgdesc="Open-source JavaScript, TypeScript, and WebAssembly runtime"

pkgver() {
    db_github_latest denoland/deno
}

source=(
    "deno.zip::https://github.com/denoland/deno/releases/download/v${pkgver}/deno-x86_64-unknown-linux-gnu.zip"
)

package() {
    mkdir -p "${pkg}/usr/bin"
    ln "${src}/deno/deno" "${pkg}/usr/bin/"
}

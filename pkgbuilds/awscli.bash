pkgdesc="Universal command line environment for AWS"

pkgver() {
    db_sponge curl -fsSL https://raw.githubusercontent.com/aws/aws-cli/v2/CHANGELOG.rst | grep -m1 -Eo '[0-9.]+'
}

source=(
    "aws.zip::https://awscli.amazonaws.com/awscli-exe-linux-x86_64-${pkgver}.zip"
)

package() {
    # Install files and binary symlinks, however the binary symlinks
    # are hardcoded to the build dir and must be overwritten later.
    "${src}/aws/install" -i "${pkg}/usr/share/awscli" -b "${pkg}/usr/bin"

    # Strip build directory off binary symlinks
    db_rebase_symlink "${pkg}/usr/bin"/*

    # Strip build directory off "current" symlink
    db_rebase_symlink "${pkg}/usr/share/awscli/v2/current"
}

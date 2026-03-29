pkgdesc="Dependencies for building GrapheneOS"

pkgver() {
    echo 1
}

# https://grapheneos.org/build
depends=(
    repo
    python3
    git
    gnupg
    openssh-client
    diffutils
    libfreetype-dev
    fontconfig
    systemd  # hostname
    libncurses-dev
    openssl
    rsync
    unzip
    zip
    nodejs
    yarn
    e2fsprogs
    gperf
    libc6:i386
    libgcc-12-dev:i386
)

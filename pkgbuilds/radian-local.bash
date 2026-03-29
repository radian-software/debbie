pkgdesc="Miscellaneous dependencies commonly used"

pkgver() {
    echo 1
}

depends=(
    apt-file
    apt-transport-https
    black
    browserpass-native
    build-essential
    caffeine
    curl
    emacs
    fd-find
    ffmpeg
    git
    git-delta
    "gnome-screenshot | kde-spectacle"
    gnome-tweaks
    gnupg
    htop
    httpie
    make
    moreutils
    mpv
    ncdu
    nmap
    pass
    "pass-otp | pass-extension-otp"
    pdftk
    pwgen
    python3-venv
    rclone
    redshift-gtk
    ripgrep
    rsync
    snapper
    sox
    sqlite3
    texinfo
    tmux
    trash-cli
    unzip
    vim
    wget
    xsel
    zbar-tools
    zenity
    zip
    zsh
)

pkgdesc="Telegram Desktop messaging app"

pkgver() {
    db_github_latest telegramdesktop/tdesktop
}

source=(
    "tsetup.tar.xz::https://github.com/telegramdesktop/tdesktop/releases/download/v${pkgver}/tsetup.${pkgver}.tar.xz"
    "logos.zip::https://telegram.org/file/464001088/1/bI7AJLo7oX4.287931.zip/374fe3b0a59dc60005"
)

package() {
    mkdir -p "${pkg}/usr/bin"
    ln "${src}/tsetup/Telegram" "${pkg}/usr/bin/telegram"

    mkdir -p "${pkg}/usr/share/icons/hicolor/scalable/apps"
    ln "${src}/logos/Logo.svg" "${pkg}/usr/share/icons/hicolor/scalable/apps/telegram.svg"

    mkdir -p "${pkg}/usr/share/applications"
    tee "${pkg}/usr/share/applications/telegram.desktop" <<EOF >/dev/null
[Desktop Entry]
Name=Telegram
Comment=New era of messaging
TryExec=/usr/bin/telegram
Exec=/usr/bin/env DESKTOPINTEGRATION=0 /usr/bin/telegram -externalupdater -- %u
Icon=org.telegram.desktop
Terminal=false
StartupWMClass=TelegramDesktop
Type=Application
Categories=Chat;Network;InstantMessaging;Qt;
MimeType=x-scheme-handler/tg;x-scheme-handler/tonsite;
Keywords=tg;chat;im;messaging;messenger;sms;tdesktop;
Actions=quit;
DBusActivatable=true
SingleMainWindow=true
X-GNOME-UsesNotifications=true
X-GNOME-SingleWindow=true

[Desktop Action quit]
Exec=/usr/bin/telegram -quit
Name=Quit Telegram
Icon=application-exit
EOF
}

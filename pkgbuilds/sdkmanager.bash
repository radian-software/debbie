pkgdesc="Download the SDK tools, platforms, and other components for Android development"

pkgver() {
    curl -fsSL https://developer.android.com/studio | db_sponge grep commandlinetools-linux | grep -Eo '[0-9]+' | head -n1
}

source=(
    "cmdline-tools.zip::https://dl.google.com/android/repository/commandlinetools-linux-${pkgver}_latest.zip"
)

package() {
    mkdir -p "${pkg}/opt/android-sdk/cmdline-tools"
    cp -lR "${src}/cmdline-tools/." "${pkg}/opt/android-sdk/cmdline-tools/"

    mkdir -p "${pkg}/usr/bin"
    cat <<"EOF" > "${pkg}/usr/bin/sdkmanager"
#!/usr/bin/env bash

exec /opt/android-sdk/cmdline-tools/bin/sdkmanager --sdk_root=/opt/android-sdk "$@"
EOF
    chmod +x "${pkg}/usr/bin/sdkmanager"
}

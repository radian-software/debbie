set -euo pipefail

db__this="$1"
db__work="$2"
db__name="$3"
db__ver="$4"

pkgver="${db__ver}"
. "${db__this}/stdlib.bash"
. "${db__this}/pkgbuilds/${db__name}.bash"

if ! declare -F makedepends &>/dev/null; then
    if [[ -n "${makedepends[@]:-}" ]]; then
        printf '%s\n' "${makedepends[@]}"
    fi
    exit
fi

tmp="${db__work}/tmp/${db__name}"
mkdir -p "${tmp}"
(
    cd "${tmp}"
    makedepends
)
rm -rf "${tmp}"

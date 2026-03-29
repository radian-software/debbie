set -euo pipefail

db__this="$1"
db__name="$2"

pkgver="unknown"
. "${db__this}/stdlib.bash"
. "${db__this}/pkgbuilds/${db__name}.bash"

if [[ -n "${options:-}" ]]; then
    printf '%s\n' "${options[@]}"
fi

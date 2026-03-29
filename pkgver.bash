set -euo pipefail

db__this="$1"
db__work="$2"
db__name="$3"

pkgver="unknown"
. "${db__this}/stdlib.bash"
. "${db__this}/pkgbuilds/${db__name}.bash"

tmp="${db__work}/tmp/${db__name}"
mkdir -p "${tmp}"
(
    cd "${tmp}"
    pkgver
)
rm -rf "${tmp}"

set -euo pipefail

db__this="$1"
db__work="$2"
db__name="$3"
db__ver="$4"

pkgver="${db__ver}"
. "${db__this}/stdlib.bash"
. "${db__this}/pkgbuilds/${db__name}.bash"

db__root="${db__work}/build/${db__name}/${db__ver//:/-}"
src="${db__root}/src"
pkg="${db__root}/pkg"
pkg_extra="${db__root}/pkg-extra"
tmp="${db__root}/tmp"
db_nuke "${pkg}" "${pkg_extra}" "${tmp}"
mkdir -p "${src}" "${pkg}" "${pkg_extra}" "${tmp}"

(
    trim() {
        sed -E 's/(\.(tar|gz|xz|zip))*$//'
    }

    cd "${src}"
    if [[ "$(type -t source)" == function ]]; then
        readarray -t source < <(source)
        unset -f source
    fi
    if [[ -z "${source[@]:-}" ]]; then
        exit 0
    fi
    fnames=()
    expected=()
    noted=
    for entry in "${source[@]}"; do
        url="${entry##*::}"
        file="${url##*/}"
        if [[ "${entry}" == *::* ]]; then
            file="${entry%::*}"
        fi
        if [[ ! -f "${file}" ]]; then
            if [[ -z "${noted}" ]]; then
                echo >&2 "====> Fetching sources for ${db__name}"
                noted=true
            fi
            wget "${url}" -O "${file}.debbie.tmp"
            mv "${file}.debbie.tmp" "${file}"
        fi
        fnames+=("${file}")
        trimmed="$(trim <<< "${file}")"
        expected+=("${trimmed}")
    done
    ls | (grep -Fvxf <(printf '%s\n' "${fnames[@]}" "${expected[@]}") ||:) | xargs rm -rf
    noted=
    for fname in "${fnames[@]}"; do
        trimmed="$(trim <<< "${fname}")"
        if [[ "${fname}" == "${trimmed}" ]] || [[ -e "${trimmed}" ]]; then
            continue
        fi
        ln "${fname}" "${fname}.debbie.tmp"
        while [[ "${fname}" != "${trimmed}" ]] && [[ -f "${fname}.debbie.tmp" ]]; do
            if [[ -z "${noted}" ]]; then
                echo >&2 "====> Extracting sources for ${db__name}"
                noted=true
            fi
            case "${fname}" in
                *.gz)
                    cat "${fname}.debbie.tmp" | gunzip > "${fname%.gz}.debbie.tmp"
                    ;;
                *.xz)
                    cat "${fname}.debbie.tmp" | unxz > "${fname%.xz}.debbie.tmp"
                    ;;
                *.tar)
                    mkdir "${fname%.tar}.debbie.tmp"
                    tar -C "${fname%.tar}.debbie.tmp" -xf "${fname}.debbie.tmp"
                    ;;
                *.zip)
                    unzip -q -d "${fname%.zip}.debbie.tmp" "${fname}.debbie.tmp"
                    ;;
                *) break ;;
            esac
            fname="${fname%.*}"
        done
        if [[ "${fname}" != "${trimmed}" ]]; then
            mv "${fname}.debbie.tmp" "${trimmed}.debbie.tmp"
        fi
        if [[ -d "${trimmed}.debbie.tmp" ]]; then
            (
                shopt -s dotglob
                cd "${trimmed}.debbie.tmp"
                while true; do
                    names=(*)
                    if (( "${#names[@]}" != 1 )); then
                        break
                    elif [[ ! -d "${names[0]}" ]]; then
                        break
                    fi
                    mv "${names[0]}" "${names[0]}.debbie.tmp"
                    mv "${names[0]}.debbie.tmp"/* ./
                    rmdir "${names[0]}.debbie.tmp"
                done
            )
        fi
        mv "${trimmed}.debbie.tmp" "${trimmed}"
    done
    rm -rf *.debbie.tmp
)

(
    cd "${tmp}"
    echo >&2 "====> Running package() for ${db__name}"
    set -x
    if declare -F package &>/dev/null; then
        package
    fi
)
db_nuke "${tmp}"

(
    cd "${pkg}"
    echo >&2 "====> Checking for errors in ${db__name}"
    bad_symlinks="$(find . -type l -lname '/home/*')"
    if [[ -n "${bad_symlinks}" ]]; then
        echo >&2 "Found absolute symlinks, which will break after installation:"
        xargs ls -lAd >&2 <<< "${bad_symlinks}"
        exit 1
    fi
)

(
    field() {
        ((cat DEBIAN/control 2>/dev/null ||:); echo x) | db_sponge sed -n "/^$1:/,/^[^ ]/p" | head -n-1 | sed -E "s/$1: ?//"
    }

    copy_field() {
        val="$(field "$1")"
        if [[ -n "${val}" ]]; then
            echo "${2:-$1}: ${val}"
        fi
    }

    finalize() {
        mkdir -p DEBIAN
        rm -f DEBIAN/md5sums
        if ! grep -q . DEBIAN/conffiles 2>/dev/null; then
            rm -f DEBIAN/conffiles
        fi
        (
            cat <<EOF
Package: $1
Version: ${db__ver}
Maintainer: Radon Rosborough <radon@intuitiveexplanations.com>
EOF
            copy_field Maintainer Original-Maintainer
            copy_field Section
            copy_field Priority
            copy_field Provides
            copy_field Conflicts
            copy_field Replaces
            all_depends=("${depends[@]}")
            orig_depends="$(field Depends)"
            if [[ -n "${orig_depends}" ]]; then
                all_depends+=("${orig_depends}")
            fi
            if [[ -n "${all_depends[@]:-}" ]]; then
                printf '%s\n' "${all_depends[@]}" | paste -sd, | sed 's/,/, /g' | sed 's/^/Depends: /'
            fi
            copy_field Recommends
            copy_field Homepage
            copy_field License
            if [[ -n "${pkgdesc:-}" ]]; then
                echo "Description: ${pkgdesc}"
            else
                desc="$(field Description)"
                if [[ -n "${desc}" ]]; then
                    echo "Description: ${desc}"
                else
                    echo "Description: No description provided"
                fi
            fi
            arch="$(field Architecture)"
            if [[ -n "${arch}" ]]; then
                echo "Architecture: ${arch}"
            else
                echo "Architecture: amd64"
            fi
            echo "X-Debbie: $2"
        ) | sponge DEBIAN/control
    }

    ls "${pkg_extra}" | while read subpkg; do
        cd "${pkg_extra}/${subpkg}"
        finalize "${subpkg}" extra
    done

    cd "${pkg}"
    finalize "${db__name}" managed

    db__debs="${db__root}/debs"
    rm -rf "${db__debs}"
    mkdir "${db__debs}"

    fakeroot dpkg-deb --build -Znone "${pkg}" "${db__debs}/${db__name}-${db__ver}.deb"
    ls "${pkg_extra}" | while read subpkg; do
        fakeroot dpkg-deb --build -Znone "${pkg_extra}/${subpkg}" "${db__debs}/${subpkg}-${db__ver}.deb"
    done
    (echo "${db__name}"; ls "${pkg_extra}") > "${db__root}/.names"
)

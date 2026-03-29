#!/usr/bin/env bash

set -euo pipefail

this="$(dirname "$(readlink -f "$0")")"
work="${XDG_CACHE_HOME:-${HOME}/.cache}/debbie"

usage() {
    cat <<"EOF" >&2
usage:
  debbie install NAME... [--ver-ttl=DURATION] [-f, --force] [-r, --rebuild]
  debbie check [NAME...] [--ver-ttl=DURATION]
  debbie upgrade [NAME...] [--ver-ttl=DURATION] [-f, --force] [-r, --rebuild]
EOF
    exit 1
}

deps=(
    curl
    dpkg-buildpackage
    fakeroot
    gcc
    g++
    git
    gpg
    gunzip
    http
    jq
    make
    sponge
    tar
    unzip
    wget
    unxz
)

check_deps() {
    for dep in "${deps[@]}"; do
        if ! command -v "${dep}" &>/dev/null; then
            echo >&2 "missing required command: ${dep}"
            exit 1
        fi
    done
}

# There is also a copy of this in stdlib.bash
db_sponge() {
    "$@" | (
        sponge || status="$?"
        case "${status:-0}" in
            0) ;;
            141) ;;
            *) exit "${status}"
        esac
    )
}

get_available() {
    ls "${this}/pkgbuilds"/*.bash | sed 's/\.bash$//' | sed 's:^.*/::'
}

get_installed() {
    dpkg-query -Wf '${Package}\t${Version}\t${X-Debbie}\n' | (grep 'managed$' ||:) | awk '{print $1 "\t" $2}'
}

match_globs() {
    lines="$(cat)"
    for glob; do
        if ! grep -qEx "[*.a-z0-9-]+" <<< "${glob}"; then
            echo >&2 "illegal package name: ${glob}"
            exit 1
        fi
        regex="${glob}"
        regex="${glob//./\.}"
        regex="${glob//\*/.*}"
        if ! echo "${lines}" | grep -x "${regex}"; then
            echo >&2 "no matching packages: ${glob}"
            exit 1
        fi
    done | sort -u
}

get_latest() {
    echo >&2 "====> Running pkgver() for ${name}"
    name="$1"
    ver="$(bash "${this}/pkgver.bash" "${this}" "${work}" "${name}" </dev/null)" || status="$?"
    if (( "${status:-0}" != 0 )); then
        echo >&2 "pkgver failed with status ${status} for ${name}"
        exit "${status}"
    fi
    if ! grep -q . <<< "${ver}"; then
        echo >&2 "pkgver did not return a version string for ${name}"
        exit 1
    fi
    lines="$(wc -l <<< "${ver}")"
    if (( "${lines}" > 1 )); then
       echo >&2 "pkgver returned multiple version strings for ${name}"
       exit 1
    fi
    echo "${ver}"
}

get_latest_with_cache() {
    name="$1"
    dur="$2"
    if ! change="$(stat -c%Y "${work}/versions/${name}" 2>/dev/null)" || (( "$(date +%s)" - "${change}" > "${dur}" )); then
        ver="$(set -e; get_latest "${name}")"
        mkdir -p "${work}/versions"
        echo "${ver}" > "${work}/versions/${name}"
    else
        ver="$(< "${work}/versions/${name}")"
    fi
    echo "${ver}"
}

do_install() {
    check_deps
    echo >&2 "====> Computing transaction"
    existing_data="$(set -e; get_installed)"
    if [[ -n "${upgrade}" ]] && (( "$#" == 0 )); then
        upgrade_all=true
        all_pkgs="$(echo "${existing_data}" | awk '{print $1}')"
    else
        upgrade_all=
        all_pkgs="$(set -e; get_available | match_globs "$@")"
    fi
    to_skip=
    if [[ -z "${force}" && -z "${upgrade}" ]]; then
        to_skip="$(echo "${existing_data}" | awk '{print $1}')"
    fi
    while read pkg; do
        if [[ -z "${pkg}" || -n "${upgrade_all}" ]]; then
            continue
        fi
        echo >&2 "note: package ${pkg} already installed, ignoring"
    done < <(echo "${all_pkgs}" | (grep -Fxf <(cat <<< "${to_skip}") ||:))
    pkgs=()
    declare -A vers
    vers=()
    declare -A old_vers
    old_vers=()
    makedepends=()
    declare -A opts
    while read pkg; do
        if [[ -z "${pkg}" ]]; then
            continue
        fi
        ver="$(set -e; get_latest_with_cache "${pkg}" "${ver_ttl}")"
        vers["${pkg}"]="${ver}"
        if [[ -n "${upgrade}" ]]; then
            existing_ver="$(echo "${existing_data}" | (grep "^${pkg//./\.}"$'\t' ||:) | awk '{print $2}')"
            old_vers["${pkg}"]="${existing_ver}"
            if [[ "${existing_ver}" == "${ver}" && -z "${force}" ]]; then
                if [[ -z "${upgrade_all}" && -z "${check_only}" ]]; then
                    echo >&2 "note: package ${pkg} already up to date, ignoring"
                fi
                continue
            fi
        fi
        pkgs+=("${pkg}")
        depends="$(bash "${this}/makedepends.bash" "${this}" "${work}" "${pkg}" "${ver}" </dev/null)"
        while read depend; do
            if [[ -n "${depend}" ]]; then
                makedepends+=("${depend}")
            fi
        done <<< "${depends}"
        options="$(bash "${this}/options.bash" "${this}" "${pkg}" </dev/null)"
        if [[ -n "${options}" ]]; then
            opts["${pkg}"]="${options}"
        fi
    done < <(echo "${all_pkgs}" | (grep -Fvxf <(cat <<< "${to_skip}") ||:))
    if [[ -n "${upgrade}" ]]; then
        echo
        {
            printf '%s\t%s\t%s\t%s\n' "Package" "Old" "New" "Status"
            while read pkg; do
                if [[ "${vers[${pkg}]}" == "${old_vers[${pkg}]}" ]]; then
                    status="-"
                else
                    status="needs-upgrade"
                fi
                printf '%s\t%s\t%s\t%s\n' "${pkg}" "${old_vers[${pkg}]:-(missing)}" "${vers[${pkg}]:-(error)}" "${status}"
            done <<< "${all_pkgs}"
        } | column -t
        echo
    fi
    if [[ -n "${check_only}" ]]; then
        exit
    fi
    if [[ -z "${pkgs[@]}" ]]; then
        echo >&2 "warning: nothing to do"
        exit
    fi
    missing=()
    missingbare=()
    for entry in "${makedepends[@]}"; do
        if dpkg -s "${entry}" &>/dev/null; then
            continue
        fi
        if sudo apt satisfy --assume-no "${entry}" &>/dev/null; then
            continue
        fi
        missing+=("${entry}")
        missingbare+=("${entry%% *}")
    done
    if [[ -n "${missing[@]}" ]]; then
        echo >&2 "====> Installing makedepends: ${missing[@]}"
        # Do the install first, then satisfy, because satisfy checks
        # the version numbers which install cannot do, yet satisfy
        # gives crap error messages compared to install.
        sudo apt install --mark-auto "${missingbare[@]}"
        sudo apt satisfy --mark-auto "${missing[@]}"
    fi
    for pkg in "${pkgs[@]}"; do
        if [[ -z "${rebuild}" && -f "${work}/build/${pkg}/${vers[${pkg}]//:/-}/.names" ]]; then
            continue
        fi
        bash "${this}/package.bash" "${this}" "${work}" "${pkg}" "${vers[${pkg}]}" </dev/null
    done
    existing=()
    names=()
    for pkg in "${pkgs[@]}"; do
        while read name; do
            names+=("${name}")
            if dpkg -s "${name}" &>/dev/null; then
                existing+=("${name}")
            fi
        done < "${work}/build/${pkg}/${vers[${pkg}]//:/-}/.names"
    done
    if [[ -n "${existing[@]}" ]]; then
        echo >&2 "====> Uninstalling existing packages: ${existing[@]}"
        sudo dpkg -r --force-depends --force-hold "${existing[@]}"
    fi
    mkdir -p "${work}/tmp"
    rm -rf "${work}/tmp"/*
    paths=()
    for pkg in "${pkgs[@]}"; do
        for fname in "${work}/build/${pkg}/${vers[${pkg}]//:/-}/debs"/*.deb; do
            ln -sT "${fname}" "${work}/tmp/${pkg}.deb"
            paths+=("${work}/tmp/${pkg}.deb")
        done
    done
    echo >&2 "====> Installing built packages: ${names[@]}"
    sudo apt install --fix-broken "${paths[@]}"
    rm -rf "${work}/tmp"/*
    tohold=()
    for pkg in "${pkgs[@]}"; do
        if grep -qFx hold <<< "${opts[${pkg}]:-}"; then
            while read name; do
                tohold+=("${name}")
            done < "${work}/build/${pkg}/${vers[${pkg}]}/.names"
        fi
    done
    if [[ -n "${tohold[@]}" ]]; then
        echo >&2 "====> Marking packages to be held: ${tohold[@]}"
        sudo apt-mark hold "${tohold[@]}"
    fi
}

args=()
ver_ttl=1h
force=
upgrade=
check_only=
rebuild=

while (( "$#" > 0 )); do
    case "$1" in
        --ver-ttl) shift; ver_ttl="$1" ;;
        --ver-ttl=*) ver_ttl="${1#--ver-ttl=}" ;;
        -f|--force) force=true ;;
        -u|--upgrade) upgrade=true ;;
        -r|--rebuild) rebuild=true ;;
        -*) usage ;;
        *) args+=("$1") ;;
    esac
    shift
done

case "${ver_ttl:-}" in
    0 ) ver_ttl="0" ;;
    *s) ver_ttl="${ver_ttl%s}" ;;
    *m) ver_ttl="$(( ${ver_ttl%m} * 60 ))" ;;
    *h) ver_ttl="$(( ${ver_ttl%h} * 3600 ))" ;;
    *d) ver_ttl="$(( ${ver_ttl%d} * 86400 ))" ;;
    * ) echo >&2 "invalid duration: ${ver_ttl}"; exit 1 ;;
esac

cmd="${args[0]:-}"
args=("${args[@]:1}")

case "${cmd}" in
    check) upgrade=true; check_only=true; do_install "${args[@]}" ;;
    install) do_install "${args[@]}" ;;
    upgrade) upgrade=true; do_install "${args[@]}" ;;
    *) usage ;;
esac

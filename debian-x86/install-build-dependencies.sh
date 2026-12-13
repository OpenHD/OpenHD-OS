#!/usr/bin/env bash
# Retry the download phase without repeating dpkg if installation itself fails.
install_build_dependencies() {
    local attempt
    for attempt in 1 2 3; do
        if "$@" --download-only; then
            "$@" --no-download
            return
        fi
        if (( attempt < 3 )); then
            printf 'APT download failed on attempt %s. Retrying.\n' "$attempt" >&2
            sleep "$((attempt * 5))"
        fi
    done
    return 100
}

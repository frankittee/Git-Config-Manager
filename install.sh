#!/bin/sh

set -eu

repository="frankittee/Git-Config-Manager"
install_dir="${G_INSTALL_DIR:-${HOME}/.local/bin}"
version="${G_VERSION:-latest}"

fail() {
    echo "g installer: $*" >&2
    exit 1
}

supports_gnu() {
    glibc_version="$(getconf GNU_LIBC_VERSION 2>/dev/null)" || return 1
    printf '%s\n' "$glibc_version" | awk '
        /^glibc [0-9]+\.[0-9]+(\.[0-9]+)*$/ {
            split($2, version, ".")
            supported = version[1] > 2 || (version[1] == 2 && version[2] >= 17)
        }
        END { exit !supported }
    '
}

command -v curl >/dev/null 2>&1 || fail "curl is required"
command -v tar >/dev/null 2>&1 || fail "tar is required"

case "$(uname -s)" in
    Linux)
        os="unknown-linux-musl"
        ;;
    Darwin)
        os="apple-darwin"
        ;;
    *)
        fail "unsupported operating system: $(uname -s)"
        ;;
esac

case "$(uname -m)" in
    x86_64 | amd64)
        arch="x86_64"
        ;;
    arm64 | aarch64)
        arch="aarch64"
        ;;
    *)
        fail "unsupported architecture: $(uname -m)"
        ;;
esac

if [ "$os" = "apple-darwin" ] && [ "$arch" = "x86_64" ] && [ "$version" = "latest" ]; then
    fail "Intel Macs are no longer built after v1.2.0; rerun with G_VERSION=1.2.0 or build from source with cargo install --git https://github.com/${repository}"
fi

if [ "$version" = "latest" ]; then
    release_url="$(curl -fsSL -o /dev/null -w '%{url_effective}' \
        "https://github.com/${repository}/releases/latest")"
    version="${release_url##*/}"
else
    case "$version" in
        v*) ;;
        *) version="v${version}" ;;
    esac
fi

download_url="https://github.com/${repository}/releases/download/${version}"
tmp_dir="$(mktemp -d)"
trap 'rm -rf "$tmp_dir"' EXIT HUP INT TERM

curl -fsSL "${download_url}/SHA256SUMS" -o "${tmp_dir}/SHA256SUMS"

checksum_for() {
    awk -v archive="$1" '$2 == archive || $2 == "*" archive { print $1; exit }' \
        "${tmp_dir}/SHA256SUMS"
}

target="${arch}-${os}"
if [ "$os" = "unknown-linux-musl" ] && supports_gnu; then
    gnu_target="${arch}-unknown-linux-gnu"
    if [ -n "$(checksum_for "g-${version}-${gnu_target}.tar.gz")" ]; then
        target="$gnu_target"
    fi
fi

archive="g-${version}-${target}.tar.gz"
expected_checksum="$(checksum_for "$archive")"
[ -n "$expected_checksum" ] || fail "checksum not found for ${archive}"

echo "Downloading g ${version} for ${target}..."
curl -fsSL "${download_url}/${archive}" -o "${tmp_dir}/${archive}"

if command -v sha256sum >/dev/null 2>&1; then
    actual_checksum="$(sha256sum "${tmp_dir}/${archive}" | awk '{ print $1 }')"
elif command -v shasum >/dev/null 2>&1; then
    actual_checksum="$(shasum -a 256 "${tmp_dir}/${archive}" | awk '{ print $1 }')"
else
    fail "sha256sum or shasum is required"
fi

[ "$actual_checksum" = "$expected_checksum" ] || fail "checksum verification failed"

tar -xzf "${tmp_dir}/${archive}" -C "$tmp_dir"
mkdir -p "$install_dir"
install -m 755 "${tmp_dir}/g" "${install_dir}/g"

echo "Installed g to ${install_dir}/g"

case ":${PATH}:" in
    *":${install_dir}:"*) ;;
    *)
        echo "Add ${install_dir} to PATH to run g."
        ;;
esac

printf '\nTo enable shell completion, add the matching line to your shell configuration:\n'
printf '%s\n' \
    '  Bash (~/.bashrc): eval "$(g completion bash)"' \
    '  Zsh (~/.zshrc, after compinit): eval "$(g completion zsh)"' \
    '  fish (~/.config/fish/config.fish): g completion fish | source'

#!/bin/sh
set -eu

if [ "$#" -lt 4 ]; then
  printf '%s\n' "Usage: build.sh <target> <source> <buildDirectory> <artifact>" >&2
  exit 1
fi

target="$1"
source_path="$2"
build_directory="$3"
artifact_path="$4"

mkdir -p "$build_directory"

base_name="$(basename "$source_path")"
stem="${base_name%.*}"
produced=""
executable="no"

case "$target" in
  rust)
    vendor_directory="${TERM_CARGO_VENDOR:-/opt/toolchains/term-cargo-vendor}"
    if [ -d "$vendor_directory" ]; then
      cargo_home="$build_directory/cargo-home"
      mkdir -p "$cargo_home"
      printf '%s\n' \
        '[net]' \
        'offline = true' \
        '' \
        '[source.crates-io]' \
        'replace-with = "vendored-sources"' \
        '' \
        '[source.vendored-sources]' \
        "directory = \"$vendor_directory\"" \
        > "$cargo_home/config.toml"
      export CARGO_HOME="$cargo_home"
      export CARGO_NET_OFFLINE=true
    fi
    term build --emit rust --compile --release --output "$build_directory" "$source_path"
    direct_binary="$build_directory/$stem"
    cargo_binary="$build_directory/${stem}-cargo/target/release/$stem"
    if [ -f "$cargo_binary" ] && [ -f "$direct_binary" ]; then
      if [ "$cargo_binary" -nt "$direct_binary" ]; then
        produced="$cargo_binary"
      else
        produced="$direct_binary"
      fi
    elif [ -f "$cargo_binary" ]; then
      produced="$cargo_binary"
    elif [ -f "$direct_binary" ]; then
      produced="$direct_binary"
    fi
    executable="yes"
    ;;
  typescript|node)
    bundler_directory="${TERM_BUNDLER_DIRECTORY:-/opt/toolchains/term-bundler}"
    if [ -d "$bundler_directory" ] && [ -n "${HOME:-}" ] && [ ! -e "$HOME/.base/@term/code/bundler" ]; then
      mkdir -p "$HOME/.base/@term/code"
      ln -s "$bundler_directory" "$HOME/.base/@term/code/bundler"
    fi
    term build --emit node --compile --output "$build_directory" "$source_path"
    candidate="$build_directory/${stem}.mjs"
    if [ -f "$candidate" ]; then
      produced="$candidate"
    fi
    ;;
  swift)
    if ! term build --emit swift --compile --output "$build_directory" "$source_path"; then
      emitted_swift="$build_directory/${stem}.swift"
      if [ "$(uname -s)" = "Linux" ] && [ -f "$emitted_swift" ] && grep -q 'URLSession' "$emitted_swift" && ! grep -q 'FoundationNetworking' "$emitted_swift"; then
        patched_swift="$build_directory/${stem}-linux.swift"
        printf '%s\n' '#if canImport(FoundationNetworking)' 'import FoundationNetworking' '#endif' > "$patched_swift"
        cat "$emitted_swift" >> "$patched_swift"
        swiftc -O "$patched_swift" -o "$build_directory/$stem"
      else
        exit 1
      fi
    fi
    candidate="$build_directory/$stem"
    if [ -f "$candidate" ]; then
      produced="$candidate"
    fi
    executable="yes"
    ;;
  kotlin)
    term build --emit kotlin --compile --output "$build_directory" "$source_path"
    candidate="$build_directory/${stem}.jar"
    if [ -f "$candidate" ]; then
      produced="$candidate"
    fi
    ;;
  *)
    printf '%s\n' "Unsupported Term target: $target (expected rust, typescript, swift, or kotlin)" >&2
    exit 1
    ;;
esac

if [ -z "$produced" ] || [ ! -f "$produced" ]; then
  printf '%s\n' "Expected compiled Term artifact for target '$target' in $build_directory" >&2
  exit 1
fi

artifact_directory="$(dirname "$artifact_path")"
mkdir -p "$artifact_directory"

if [ ! "$produced" -ef "$artifact_path" ]; then
  cp "$produced" "$artifact_path"
fi

if [ "$executable" = "yes" ]; then
  chmod 755 "$artifact_path"
fi

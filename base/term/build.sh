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
    term build --emit node --compile --output "$build_directory" "$source_path"
    candidate="$build_directory/${stem}.mjs"
    if [ -f "$candidate" ]; then
      produced="$candidate"
    fi
    ;;
  swift)
    term build --emit swift --compile --output "$build_directory" "$source_path"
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

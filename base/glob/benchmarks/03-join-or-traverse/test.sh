#!/usr/bin/env bash
set -euo pipefail

code_file="$1"
pattern="$(cat "$code_file")"
scratch_directory="$(mktemp -d "${TMPDIR:-/tmp}/codework-glob-03.XXXXXX")"

mkdir -p "$scratch_directory/machines"
printf "host-arm64\taarch64\n" > "$scratch_directory/machines/term.meta"
printf "host-x64\tx86_64\n" > "$scratch_directory/machines/go.meta"

for relative_path in \
  "graph/term/depends/rust.edge" \
  "graph/term/depends/typescript.edge" \
  "graph/term/rust/depends/llvm.edge" \
  "graph/term/typescript/depends/node.edge" \
  "graph/term/rust/llvm/depends/libc.edge" \
  "graph/term/typescript/node/depends/libc.edge" \
  "graph/c/depends/libc.edge"
do
  mkdir -p "$scratch_directory/$(dirname "$relative_path")"
  : > "$scratch_directory/$relative_path"
done

IFS=$'\t' read -r host architecture < "$scratch_directory/machines/term.meta"

(
  cd "$scratch_directory"
  shopt -s globstar nullglob
  for matched in $pattern; do
    IFS='/' read -r -a segments <<< "$matched"
    segment_count="${#segments[@]}"
    depth="$((segment_count - 3))"
    target_filename="${segments[$((segment_count - 1))]}"
    target_language="${target_filename%.edge}"
    printf "term\t%s\t%s\t%s\t%d\n" "$host" "$architecture" "$target_language" "$depth"
  done
) | awk -F '\t' '
{
  target = $4
  depth = $5 + 0
  if (!(target in minimum_depth) || depth < minimum_depth[target]) {
    minimum_depth[target] = depth
    row_prefix[target] = $1 "\t" $2 "\t" $3
  }
}
END {
  for (target in minimum_depth) {
    printf "%s\t%s\t%d\n", row_prefix[target], target, minimum_depth[target]
  }
}
' | LC_ALL=C sort -t $'\t' -k5,5n -k4,4

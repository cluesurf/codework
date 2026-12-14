#!/bin/sh
set -eu

code_file="$1"

rg -N -o -r '$kind	$first	$second	$third' -f "$code_file" <<'EOF' | awk -F '\t' '
$1 == "machine" {
  machine_host[$2] = $3
  machine_architecture[$2] = $4
}
$1 == "assignment" {
  language_machine[$2] = $3
}
$1 == "edge" {
  edge_count += 1
  edge_source[edge_count] = $2
  edge_target[edge_count] = $3
}
END {
  start = "term"
  machine_id = language_machine[start]
  host = machine_host[machine_id]
  architecture = machine_architecture[machine_id]

  head = 1
  tail = 1
  queue[1] = start
  visited[start] = 1
  depth[start] = 0

  while (head <= tail) {
    current = queue[head]
    head += 1
    for (index_item = 1; index_item <= edge_count; index_item += 1) {
      if (edge_source[index_item] == current) {
        target = edge_target[index_item]
        if (!(target in visited)) {
          visited[target] = 1
          depth[target] = depth[current] + 1
          tail += 1
          queue[tail] = target
          printf "%s\t%s\t%s\t%s\t%d\n", start, host, architecture, target, depth[target]
        }
      }
    }
  }
}
' | LC_ALL=C sort -t '	' -k5,5n -k4,4
machine	m-arm64	host-arm64	aarch64
machine	m-x64	host-x64	x86_64
assignment	c	m-arm64
assignment	rust	m-arm64
assignment	term	m-arm64
assignment	go	m-x64
edge	term	rust
edge	term	typescript
edge	rust	llvm
edge	typescript	node
edge	llvm	libc
edge	node	libc
edge	c	libc
EOF

# Running `nu --ide-check 10 <file>` emits JSON diagnostics with exact
# source spans and repair hints (such as changing `let` to `mut`).
let temporary_file = (mktemp --tmpdir --suffix ".nu")
"let count = 1\n$count = 2\n" | save --force $temporary_file

let diagnostics = (
  ^nu --ide-check 10 $temporary_file
  | lines
  | each {|line| $line | from json }
)

print $diagnostics

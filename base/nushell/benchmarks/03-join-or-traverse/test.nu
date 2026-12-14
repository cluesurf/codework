use code.nu *

let machines = [
  [machine_id host architecture cpu_count operating_system];
  ["m-arm64" "host-arm64" "aarch64" 12 "macos"]
  ["m-x64" "host-x64" "x86_64" 16 "linux"]
]

let language_machines = [
  [language machine_id];
  ["c" "m-arm64"]
  ["rust" "m-arm64"]
  ["term" "m-arm64"]
  ["go" "m-x64"]
]

let dependencies = [
  [source_language target_language];
  ["term" "rust"]
  ["term" "typescript"]
  ["rust" "llvm"]
  ["typescript" "node"]
  ["llvm" "libc"]
  ["node" "libc"]
  ["c" "libc"]
]

traverse-dependencies-with-machine "term" $machines $language_machines $dependencies
| each {|row| $"($row.source_language)\t($row.host)\t($row.architecture)\t($row.target_language)\t($row.minimum_depth)" }
| str join "\n"
| print

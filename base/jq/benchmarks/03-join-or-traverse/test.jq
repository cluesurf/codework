include "code";

{
  "machines": [
    {"machine_id": "m-arm64", "host": "host-arm64", "architecture": "aarch64", "cpu_count": 12, "operating_system": "macos"},
    {"machine_id": "m-x64", "host": "host-x64", "architecture": "x86_64", "cpu_count": 16, "operating_system": "linux"}
  ],
  "language_machines": [
    {"language": "c", "machine_id": "m-arm64"},
    {"language": "rust", "machine_id": "m-arm64"},
    {"language": "term", "machine_id": "m-arm64"},
    {"language": "go", "machine_id": "m-x64"}
  ],
  "dependencies": [
    {"source_language": "term", "target_language": "rust"},
    {"source_language": "term", "target_language": "typescript"},
    {"source_language": "rust", "target_language": "llvm"},
    {"source_language": "typescript", "target_language": "node"},
    {"source_language": "llvm", "target_language": "libc"},
    {"source_language": "node", "target_language": "libc"},
    {"source_language": "c", "target_language": "libc"}
  ]
}
| traverse_dependencies_with_machine("term")
| .[]
| "\(.source_language)\t\(.host)\t\(.architecture)\t\(.target_language)\t\(.minimum_depth)"

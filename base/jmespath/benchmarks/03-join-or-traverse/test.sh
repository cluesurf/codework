#!/bin/sh
set -eu

code_file="$1"

jp -f "$code_file" <<'EOF'
{
  "languages": [
    {
      "name": "term",
      "machine": {"host": "host-arm64", "architecture": "aarch64", "cpu_count": 12, "operating_system": "macos"},
      "dependencies": [
        {
          "name": "rust",
          "dependencies": [
            {
              "name": "llvm",
              "dependencies": [
                {"name": "libc", "dependencies": []}
              ]
            }
          ]
        },
        {
          "name": "typescript",
          "dependencies": [
            {
              "name": "node",
              "dependencies": [
                {"name": "libc", "dependencies": []}
              ]
            }
          ]
        }
      ]
    },
    {
      "name": "go",
      "machine": {"host": "host-x64", "architecture": "x86_64", "cpu_count": 16, "operating_system": "linux"},
      "dependencies": []
    }
  ]
}
EOF

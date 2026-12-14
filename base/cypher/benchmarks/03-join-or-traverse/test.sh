#!/bin/sh
set -eu

code_file="$1"

{
  cat <<'EOF'
MATCH (existing) WHERE existing:Language OR existing:Machine DETACH DELETE existing;
CREATE
  (mArm64:Machine {machine_id: 'm-arm64', host: 'host-arm64', architecture: 'aarch64', cpu_count: 12, operating_system: 'macos'}),
  (mX64:Machine {machine_id: 'm-x64', host: 'host-x64', architecture: 'x86_64', cpu_count: 16, operating_system: 'linux'}),
  (term:Language {name: 'term'}),
  (rust:Language {name: 'rust'}),
  (typescript:Language {name: 'typescript'}),
  (llvm:Language {name: 'llvm'}),
  (node:Language {name: 'node'}),
  (cLang:Language {name: 'c'}),
  (libc:Language {name: 'libc'}),
  (goLang:Language {name: 'go'}),
  (term)-[:RUNS_ON]->(mArm64),
  (rust)-[:RUNS_ON]->(mArm64),
  (cLang)-[:RUNS_ON]->(mArm64),
  (goLang)-[:RUNS_ON]->(mX64),
  (term)-[:DEPENDS_ON]->(rust),
  (term)-[:DEPENDS_ON]->(typescript),
  (rust)-[:DEPENDS_ON]->(llvm),
  (typescript)-[:DEPENDS_ON]->(node),
  (llvm)-[:DEPENDS_ON]->(libc),
  (node)-[:DEPENDS_ON]->(libc),
  (cLang)-[:DEPENDS_ON]->(libc);
EOF
  cat "$code_file"
} | cypher-shell --format plain

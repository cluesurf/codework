#!/bin/sh
set -eu

code_file="$1"
expression="$(cat "$code_file")"

printf '%s\n' '<suite>
  <machines>
    <machine machine_id="m-arm64" host="host-arm64" architecture="aarch64" cpu_count="12" operating_system="macos"/>
    <machine machine_id="m-x64" host="host-x64" architecture="x86_64" cpu_count="16" operating_system="linux"/>
  </machines>
  <language_machines>
    <assignment language="c" machine_id="m-arm64"/>
    <assignment language="rust" machine_id="m-arm64"/>
    <assignment language="term" machine_id="m-arm64"/>
    <assignment language="go" machine_id="m-x64"/>
  </language_machines>
  <dependencies>
    <edge source="term" target="rust"/>
    <edge source="term" target="typescript"/>
    <edge source="rust" target="llvm"/>
    <edge source="typescript" target="node"/>
    <edge source="llvm" target="libc"/>
    <edge source="node" target="libc"/>
    <edge source="c" target="libc"/>
  </dependencies>
</suite>' | xidel --silent --xml - --xpath "$expression"

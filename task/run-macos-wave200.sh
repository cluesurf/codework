#!/usr/bin/env bash
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
ROOT_DIR="$(cd "${SCRIPT_DIR}/.." && pwd)"
cd "${ROOT_DIR}"

export PATH="/opt/homebrew/bin:/opt/homebrew/sbin:${HOME}/.cargo/bin:${HOME}/.moon/bin:${HOME}/.opam/default/bin:/usr/local/bin:/usr/bin:/bin:${PATH}"
for user_home in /Users/*; do
  [ -d "${user_home}/.cargo/bin" ] && export PATH="${user_home}/.cargo/bin:${PATH}"
  [ -d "${user_home}/.moon/bin" ] && export PATH="${user_home}/.moon/bin:${PATH}"
  [ -d "${user_home}/.opam/default/bin" ] && export PATH="${user_home}/.opam/default/bin:${PATH}"
  [ -d "${user_home}/.dotnet" ] && export PATH="${user_home}/.dotnet:${PATH}"
done
export DOTNET_EnableWriteXorExecute=0

echo "==> Building native Rust codework-runner"
cargo build --release --manifest-path tool/runner/Cargo.toml

mkdir -p tmp/m5-wave200-reports

LANGUAGES=(
  algol-60 apl awk bc bison c-shell datalog dc fasm flex gas intercal
  latex lisp logo m4 make matlab metamath modula-2 nasm sed shell
  smalltalk snobol sql tcl verilog vhdl yasm
  antlr asciidoc capnproto cmake csv flatbuffers gdscript graphql hcl
  idris-2 inko jq json5 jsonc jsonnet less luau markdown menhir meson
  micropython nix protobuf regex roc sass scss sparql starlark
  systemverilog terraform-hcl thrift toml tree-sitter uiua xml xpath
  xquery xslt yaml
)

for lang in "${LANGUAGES[@]}"; do
  echo "==> [M5 Pro Wave-200] bench ${lang}"
  ./tool/runner/target/release/test bench \
    --language "${lang}" \
    --runs 7 \
    --allow-untrusted-host \
    --output "tmp/m5-wave200-reports/${lang}.json" || true
done

echo "==> Merging M5 Pro Wave-200 reports"
python3 - <<'PY'
import glob, json, pathlib

parts = sorted(glob.glob("tmp/m5-wave200-reports/*.json"))
merged = None
results = []
passed_langs = set()

for p in parts:
    try:
        data = json.loads(pathlib.Path(p).read_text())
    except Exception:
        continue
    if merged is None:
        merged = {k: v for k, v in data.items() if k != "results"}
    for r in data.get("results", []):
        if r.get("status") == "pass":
            passed_langs.add(r.get("language"))
            results.append(r)

if merged is None:
    merged = {"schema_version": 1, "results": []}
merged["results"] = results
pathlib.Path("tmp/m5-wave200-merged.json").write_text(json.dumps(merged, indent=2) + "\n")
print(f"MERGED: {len(passed_langs)} passing languages, {len(results)} passing results -> tmp/m5-wave200-merged.json")
print("PASSING:", ", ".join(sorted(passed_langs)))
PY

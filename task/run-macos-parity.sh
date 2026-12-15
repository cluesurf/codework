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

mkdir -p tmp/m5-reports

LANGUAGES=(
  acl2 ada agda algol-68 alloy ant-lang ats basedpl bend-1 bqn
  c3 c6 clojure cobol common-lisp crystal cue d dart delphi
  dhall elixir fennel forth fstar gleam grain groovy hare haskell
  haxe icon janet kcl koka maude minizinc mojo moonbit nickel
  nim nushell nusmv ocaml pascal pkl pony postscript prism-lang prolog
  promela r racket raku rescript rexx rocq scala scheme smt-lib
  spin standard-ml tlaplus tov tptp typst v vanta vbnet whim why3
)

for lang in "${LANGUAGES[@]}"; do
  echo "==> [M5 Pro] bench ${lang}"
  ./tool/runner/target/release/test bench \
    --language "${lang}" \
    --runs 7 \
    --allow-untrusted-host \
    --output "tmp/m5-reports/${lang}.json" || true
done

echo "==> Merging M5 Pro parity reports"
python3 - <<'PY'
import glob, json, pathlib

parts = sorted(glob.glob("tmp/m5-reports/*.json"))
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
pathlib.Path("tmp/m5-parity-merged.json").write_text(json.dumps(merged, indent=2) + "\n")
print(f"MERGED: {len(passed_langs)} passing languages, {len(results)} passing results -> tmp/m5-parity-merged.json")
print("PASSING:", ", ".join(sorted(passed_langs)))
PY

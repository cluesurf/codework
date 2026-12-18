#!/usr/bin/env bash
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
ROOT_DIR="$(cd "${SCRIPT_DIR}/.." && pwd)"
cd "${ROOT_DIR}"

export PATH="${HOME}/.local/bin:${HOME}/.zerolang/bin:/opt/homebrew/bin:/opt/homebrew/sbin:${HOME}/.cargo/bin:${HOME}/go/bin:/usr/local/bin:/usr/bin:/bin:${PATH}"
for user_home in /Users/*; do
  [ -d "${user_home}/.local/bin" ] && export PATH="${user_home}/.local/bin:${PATH}"
  [ -d "${user_home}/.zerolang/bin" ] && export PATH="${user_home}/.zerolang/bin:${PATH}"
  [ -d "${user_home}/.cargo/bin" ] && export PATH="${user_home}/.cargo/bin:${PATH}"
done

echo "==> Building native Rust codework-runner"
cargo build --release --manifest-path tool/runner/Cargo.toml

mkdir -p tmp/m5-emerging-reports

# Domain-pack languages (auto-discover all benchmarks in their pack)
PACK_LANGUAGES=(zero muro tacit)
for lang in "${PACK_LANGUAGES[@]}"; do
  echo "==> [M5 Pro Emerging] bench ${lang}"
  ./tool/runner/target/release/test bench \
    --language "${lang}" \
    --runs 7 \
    --allow-untrusted-host \
    --output "tmp/m5-emerging-reports/${lang}.json" || true
done

# Standard languages (01-hello-world starter track)
STD_LANGUAGES=(codong hot ilo lume separan)
for lang in "${STD_LANGUAGES[@]}"; do
  echo "==> [M5 Pro Emerging] bench ${lang} (01-hello-world)"
  ./tool/runner/target/release/test bench \
    --language "${lang}" \
    --benchmark 01-hello-world \
    --runs 7 \
    --allow-untrusted-host \
    --output "tmp/m5-emerging-reports/${lang}.json" || true
done

echo "==> Merging M5 Pro Emerging reports"
python3 - <<'PY'
import glob, json, pathlib

merged = None
seen = {}
for path_str in sorted(glob.glob("tmp/m5-emerging-reports/*.json")):
    data = json.loads(pathlib.Path(path_str).read_text())
    if merged is None:
        merged = dict(data)
        merged["results"] = []
    for row in data.get("results", []):
        key = (row.get("language"), row.get("configuration", "default"), row.get("benchmark"))
        if key not in seen or (seen[key].get("status") != "pass" and row.get("status") == "pass"):
            seen[key] = row

if merged is not None:
    merged["results"] = [seen[k] for k in sorted(seen.keys())]
    out = pathlib.Path("tmp/m5-emerging-merged.json")
    out.write_text(json.dumps(merged, indent=2) + "\n")
    passed = [r for r in merged["results"] if r.get("status") == "pass"]
    langs = sorted({r["language"] for r in passed})
    print(f"Merged {len(passed)} passing results across {len(langs)} languages -> {out}")
    print("Passing languages:", ", ".join(langs))
PY

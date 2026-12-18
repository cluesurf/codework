#!/usr/bin/env bash
set -euo pipefail

# Install macOS arm64 (Apple Silicon) emerging / agent-first / verified-systems
# toolchains (zero/zerolang, muro, tacit, codong, hot, ilo, lume, separan)
# into $HOME/.local/bin so codework-runner finds them without root.

BIN_DIR="${HOME}/.local/bin"
OPT_DIR="${HOME}/.local/share/codework-emerging"
mkdir -p "${BIN_DIR}" "${OPT_DIR}"
export PATH="${BIN_DIR}:${HOME}/.zerolang/bin:/opt/homebrew/bin:${HOME}/.cargo/bin:${HOME}/go/bin:${PATH}"

echo "==> [1/8] zero (vercel-labs/zerolang)"
curl -fsSL https://zerolang.ai/install.sh | ZEROLANG_PREFIX="${HOME}/.zerolang" sh
ln -sf "${HOME}/.zerolang/bin/zero" "${BIN_DIR}/zero"

echo "==> [2/8] ilo (ilo-lang/ilo)"
curl -fsSL https://ilo-lang.ai/install.sh | sh || true
if [ -x "${HOME}/.ilo/bin/ilo" ]; then
  ln -sf "${HOME}/.ilo/bin/ilo" "${BIN_DIR}/ilo"
fi

echo "==> [3/8] hot (hot-dev/hot v3.0.24)"
mkdir -p "${OPT_DIR}/hot"
curl -fsSL "https://github.com/hot-dev/hot/releases/download/v3.0.24/hot-aarch64-apple-darwin.tar.gz" \
  | tar -xz -C "${OPT_DIR}/hot" || true
find "${OPT_DIR}/hot" -name hot -type f -perm +111 -exec ln -sf {} "${BIN_DIR}/hot" \; || true

echo "==> [4/8] tacit (weetster/tacit v0.7.10)"
mkdir -p "${OPT_DIR}/tacit"
curl -fsSL "https://github.com/weetster/tacit/releases/download/v0.7.10/tacit-0.7.10-aarch64-apple-darwin.tar.gz" \
  | tar -xz -C "${OPT_DIR}/tacit" --strip-components=1 || true
if [ -x "${OPT_DIR}/tacit/bin/tacit" ]; then
  ln -sf "${OPT_DIR}/tacit/bin/tacit" "${BIN_DIR}/tacit"
fi

echo "==> [5/8] muro (murolang/muro v0.28.14)"
curl -fsSL "https://github.com/murolang/muro/releases/download/v0.28.14/muro-0.28.14-darwin-aarch64" \
  -o "${BIN_DIR}/muro" && chmod +x "${BIN_DIR}/muro" || true

echo "==> [6/8] codong (brettinhere/Codong v0.1.3)"
curl -fsSL "https://github.com/brettinhere/Codong/releases/download/v0.1.3/codong-darwin-arm64" \
  -o "${BIN_DIR}/codong" && chmod +x "${BIN_DIR}/codong" || true

echo "==> [7/8] lume (mavboas/lume via Go)"
if command -v go >/dev/null 2>&1; then
  if [ ! -d "${OPT_DIR}/lume" ]; then
    git clone --depth 1 https://github.com/mavboas/lume "${OPT_DIR}/lume"
  fi
  (cd "${OPT_DIR}/lume" && GOTOOLCHAIN=auto go build -o "${BIN_DIR}/lume" ./cmd/lume) || true
fi

echo "==> [8/8] separan (pip3)"
python3 -m pip install --user --break-system-packages separan || true

echo ""
echo "==> Installed toolchains check:"
for cmd in zero ilo hot tacit muro codong lume separan; do
  if command -v "${cmd}" >/dev/null 2>&1; then
    echo "  OK       ${cmd} -> $(command -v "${cmd}")"
  else
    echo "  MISSING  ${cmd}"
  fi
done

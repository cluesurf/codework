# Shared helpers and package dispatch for task/install.sh (pure POSIX sh).
# Zero external runtime dependencies: works on bare macOS, Linux, and Git Bash/WSL.

LANGUAGE_REGISTRY=""
CURRENT_FAMILY=""
APT_UPDATED=0

detect_platform() {
  kernel_name="$(uname -s 2>/dev/null || printf 'unknown')"
  case "$kernel_name" in
    Darwin*) OPERATING_SYSTEM="macos" ;;
    Linux*) OPERATING_SYSTEM="linux" ;;
    MINGW*|MSYS*|CYGWIN*) OPERATING_SYSTEM="windows" ;;
    *) OPERATING_SYSTEM="linux" ;;
  esac

  if [ "$PREFERRED_MANAGER" != "auto" ]; then
    PACKAGE_MANAGER="$PREFERRED_MANAGER"
    return 0
  fi

  if [ "$OPERATING_SYSTEM" = "macos" ]; then
    if command -v brew >/dev/null 2>&1; then
      PACKAGE_MANAGER="brew"
    else
      PACKAGE_MANAGER="none"
    fi
    return 0
  fi

  if command -v apt-get >/dev/null 2>&1; then
    PACKAGE_MANAGER="apt"
  elif command -v dnf >/dev/null 2>&1; then
    PACKAGE_MANAGER="dnf"
  elif command -v pacman >/dev/null 2>&1; then
    PACKAGE_MANAGER="pacman"
  elif command -v brew >/dev/null 2>&1; then
    PACKAGE_MANAGER="brew"
  else
    PACKAGE_MANAGER="none"
  fi
}

run_command() {
  printf '  $'
  for word in "$@"; do
    printf ' %s' "$word"
  done
  printf '\n'
  if [ "$DRY_RUN" -eq 1 ]; then
    return 0
  fi
  "$@"
}

run_privileged() {
  if [ "$OPERATING_SYSTEM" = "linux" ] && [ "$(id -u 2>/dev/null || printf '1')" != "0" ] && command -v sudo >/dev/null 2>&1; then
    run_command sudo "$@"
  else
    run_command "$@"
  fi
}

ensure_apt_updated() {
  if [ "$APT_UPDATED" -eq 0 ]; then
    APT_UPDATED=1
    run_privileged apt-get update
  fi
}

# Register a standard package-manager language row:
#   register_package <slug> <probe> <brew_spec> <apt_spec> <dnf_spec> <pacman_spec>
# Spec prefixes:
#   brew:cask:<name>  |  snap:<name>  |  cargo:<crate>  |  npm:<package>
#   pip:<package>     |  opam:<pkg>   |  dotnet:<tool>  |  - (unavailable)
register_package() {
  LANGUAGE_REGISTRY="${LANGUAGE_REGISTRY}$1|${CURRENT_FAMILY}|package|$2|$3|$4|$5|$6
"
}

# Register a language with a dedicated shell function:
#   register_custom <slug> <probe> <function_name> <summary>
register_custom() {
  LANGUAGE_REGISTRY="${LANGUAGE_REGISTRY}$1|${CURRENT_FAMILY}|custom|$2|$3|$4||
"
}

# Register a manual-install language:
#   register_manual <slug> <probe> <url_or_note>
register_manual() {
  LANGUAGE_REGISTRY="${LANGUAGE_REGISTRY}$1|${CURRENT_FAMILY}|manual|$2|$3|||
"
}

word_in_list() {
  needle="$1"
  haystack="$2"
  for candidate in $haystack; do
    if [ "$candidate" = "$needle" ]; then
      return 0
    fi
  done
  return 1
}

# Binaries that use a non-standard version flag (all others default to `--version`).
PROBE_EXISTENCE_ONLY="
  acl2
  fasm
  NuSMV
"

PROBE_SUBCOMMAND_VERSION="
  alloy
  bal
  cue
  dhall
  flow
  go
  hare
  isabelle
  kcl
  moon
  odin
  roc
  scala-cli
  terraform
  ucm
  v
  zig
"

PROBE_SINGLE_DASH_VERSION="
  actionlint
  antlr4
  ec
  fbc
  frama-c
  hcl2json
  javac
  kotlinc
  ocamlopt
  thrift
"

PROBE_SHORT_LOWER_V="
  asn1c
  basex
  janet
  luajit
  perl
  rexx
  snobol4
"

PROBE_SHORT_UPPER_V="
  icont
  iverilog
  spin
"

probe_language() {
  probe_binary="$1"
  DETECTED_VERSION=""
  if [ -z "$probe_binary" ] || ! command -v "$probe_binary" >/dev/null 2>&1; then
    return 1
  fi

  if word_in_list "$probe_binary" "$PROBE_EXISTENCE_ONLY"; then
    DETECTED_VERSION="installed"
    return 0
  fi

  probe_status=0
  if word_in_list "$probe_binary" "$PROBE_SUBCOMMAND_VERSION"; then
    probe_output="$("$probe_binary" version < /dev/null 2>&1)" || probe_status=$?
  elif word_in_list "$probe_binary" "$PROBE_SINGLE_DASH_VERSION"; then
    probe_output="$("$probe_binary" -version < /dev/null 2>&1)" || probe_status=$?
  elif word_in_list "$probe_binary" "$PROBE_SHORT_LOWER_V"; then
    probe_output="$("$probe_binary" -v < /dev/null 2>&1)" || probe_status=$?
  elif word_in_list "$probe_binary" "$PROBE_SHORT_UPPER_V"; then
    probe_output="$("$probe_binary" -V < /dev/null 2>&1)" || probe_status=$?
  elif [ "$probe_binary" = "fpc" ]; then
    probe_output="$(fpc -iV < /dev/null 2>&1)" || probe_status=$?
  elif [ "$probe_binary" = "erl" ]; then
    probe_output="$(erl -eval 'io:format("OTP ~s~n", [erlang:system_info(otp_release)]), halt().' -noshell < /dev/null 2>&1)" || probe_status=$?
  elif [ "$probe_binary" = "mlton" ]; then
    probe_output="$(mlton < /dev/null 2>&1)" || probe_status=$?
  elif [ "$probe_binary" = "helm" ]; then
    probe_output="$(helm version --short < /dev/null 2>&1)" || probe_status=$?
  elif [ "$probe_binary" = "kubectl" ]; then
    probe_output="$(kubectl version --client < /dev/null 2>&1)" || probe_status=$?
  else
    probe_output="$("$probe_binary" --version < /dev/null 2>&1)" || probe_status=$?
  fi

  if [ "$probe_status" -ne 0 ]; then
    return 1
  fi

  first_line=""
  while IFS= read -r output_line <&4; do
    trimmed_line="$(printf '%s' "$output_line" | sed 's/^[[:space:]]*//;s/[[:space:]]*$//')"
    if [ -n "$trimmed_line" ]; then
      first_line="$trimmed_line"
      break
    fi
  done 4<<EOF
$probe_output
EOF

  DETECTED_VERSION="$(printf '%s' "${first_line:-installed}" | cut -c1-72)"
  return 0
}

select_table_spec() {
  brew_spec="$1"
  apt_spec="$2"
  dnf_spec="$3"
  pacman_spec="$4"
  case "$PACKAGE_MANAGER" in
    brew) printf '%s' "$brew_spec" ;;
    apt) printf '%s' "$apt_spec" ;;
    dnf) printf '%s' "$dnf_spec" ;;
    pacman) printf '%s' "$pacman_spec" ;;
    *) printf '-' ;;
  esac
}

describe_table_spec() {
  spec="$1"
  case "$spec" in
    -|"" ) printf 'unavailable on %s' "$PACKAGE_MANAGER" ;;
    brew:cask:*) printf 'brew install --cask %s' "${spec#brew:cask:}" ;;
    snap:*) printf 'sudo snap install %s --classic' "${spec#snap:}" ;;
    cargo:*) printf 'cargo install %s' "${spec#cargo:}" ;;
    npm:*) printf 'npm install -g %s' "${spec#npm:}" ;;
    pip:*) printf 'pipx install %s (or pip3 install --user %s)' "${spec#pip:}" "${spec#pip:}" ;;
    opam:*) printf 'opam install %s' "${spec#opam:}" ;;
    dotnet:*) printf 'dotnet tool install --global %s' "${spec#dotnet:}" ;;
    *)
      case "$PACKAGE_MANAGER" in
        brew) printf 'brew install %s' "$spec" ;;
        apt)
          if [ "$ASSUME_YES" -eq 1 ]; then
            printf 'sudo apt-get install -y %s' "$spec"
          else
            printf 'sudo apt-get install %s' "$spec"
          fi
          ;;
        dnf)
          if [ "$ASSUME_YES" -eq 1 ]; then
            printf 'sudo dnf install -y %s' "$spec"
          else
            printf 'sudo dnf install %s' "$spec"
          fi
          ;;
        pacman)
          if [ "$ASSUME_YES" -eq 1 ]; then
            printf 'sudo pacman -S --noconfirm %s' "$spec"
          else
            printf 'sudo pacman -S %s' "$spec"
          fi
          ;;
        *) printf 'unavailable (no package manager detected)' ;;
      esac
      ;;
  esac
}

install_from_table() {
  spec="$(select_table_spec "$1" "$2" "$3" "$4")"
  case "$spec" in
    -|"")
      return 10
      ;;
    brew:cask:*)
      command -v brew >/dev/null 2>&1 || return 10
      run_command brew install --cask "${spec#brew:cask:}"
      ;;
    snap:*)
      command -v snap >/dev/null 2>&1 || return 10
      run_privileged snap install "${spec#snap:}" --classic
      ;;
    cargo:*)
      command -v cargo >/dev/null 2>&1 || return 10
      run_command cargo install "${spec#cargo:}"
      ;;
    npm:*)
      command -v npm >/dev/null 2>&1 || return 10
      run_command npm install -g "${spec#npm:}"
      ;;
    pip:*)
      if command -v pipx >/dev/null 2>&1; then
        run_command pipx install "${spec#pip:}"
      elif command -v pip3 >/dev/null 2>&1; then
        run_command pip3 install --user "${spec#pip:}"
      elif command -v pip >/dev/null 2>&1; then
        run_command pip install --user "${spec#pip:}"
      else
        return 10
      fi
      ;;
    opam:*)
      command -v opam >/dev/null 2>&1 || return 10
      if [ "$ASSUME_YES" -eq 1 ]; then
        run_command opam install -y "${spec#opam:}"
      else
        run_command opam install "${spec#opam:}"
      fi
      ;;
    dotnet:*)
      command -v dotnet >/dev/null 2>&1 || return 10
      run_command dotnet tool install --global "${spec#dotnet:}"
      ;;
    *)
      case "$PACKAGE_MANAGER" in
        brew)
          run_command brew install "$spec"
          ;;
        apt)
          ensure_apt_updated
          if [ "$ASSUME_YES" -eq 1 ]; then
            run_privileged apt-get install -y "$spec"
          else
            run_privileged apt-get install "$spec"
          fi
          ;;
        dnf)
          if [ "$ASSUME_YES" -eq 1 ]; then
            run_privileged dnf install -y "$spec"
          else
            run_privileged dnf install "$spec"
          fi
          ;;
        pacman)
          if [ "$ASSUME_YES" -eq 1 ]; then
            run_privileged pacman -S --noconfirm "$spec"
          else
            run_privileged pacman -S "$spec"
          fi
          ;;
        *)
          return 10
          ;;
      esac
      ;;
  esac
}

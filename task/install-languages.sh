#!/usr/bin/env sh
# Cross-platform language toolchain installer for codework (macOS, Linux, Git Bash/WSL).
# Reads base/toolchains.json directly with zero Rust or Node build required.

set -eu

script_directory="$(CDPATH= cd -- "$(dirname -- "$0")" && pwd)"
repository_directory="$(CDPATH= cd -- "$script_directory/.." && pwd)"
catalog_path="$repository_directory/base/toolchains.json"

requested_names=""
requested_families=""
select_all=0
check_only=0
dry_run=0
preferred_manager="auto"
show_help=0

print_usage() {
  cat <<'USAGE'
usage:
  sh task/install-languages.sh --name <slug[,slug2,...]> [--dry-run] [--manager <manager>]
  sh task/install-languages.sh --family <family[,family2,...]> [--dry-run] [--manager <manager>]
  sh task/install-languages.sh --all [--dry-run] [--manager <manager>]
  sh task/install-languages.sh --check [--name <slugs>] [--family <families>] [--manager <manager>]

options:
  --name <slugs>        Comma-separated language slugs to install or check (repeatable)
  --language <slugs>    Alias for --name
  --family <families>   Filter by language family (systems, managed, scripting, functional, formal, data, hardware, contracts)
  --all                 Select every language in base/toolchains.json
  --check               Inspect installed status and resolved install commands without installing
  --list                Alias for --check
  --dry-run             Print exact install commands without executing them
  --manager <name>      Force a package manager (auto, brew, brew_cask, apt, dnf, pacman, winget, scoop, choco, rustup, cargo, npm, pip, pipx, dotnet, opam, elan, ghcup, command)
  --help, -h            Show this help message
USAGE
}

normalize_lowercase() {
  printf '%s' "$1" | tr '[:upper:]' '[:lower:]'
}

append_comma_items() {
  current_list="$1"
  raw_value="$2"
  normalized="$(normalize_lowercase "$raw_value")"
  old_ifs="$IFS"
  IFS=","
  set -f
  for item in $normalized; do
    trimmed="$(printf '%s' "$item" | tr -d '[:space:]')"
    if [ -n "$trimmed" ]; then
      case " $current_list " in
        *" $trimmed "*) ;;
        *)
          if [ -z "$current_list" ]; then
            current_list="$trimmed"
          else
            current_list="$current_list $trimmed"
          fi
          ;;
      esac
    fi
  done
  set +f
  IFS="$old_ifs"
  printf '%s' "$current_list"
}

normalize_manager_name() {
  raw_manager="$(normalize_lowercase "$1")"
  case "$raw_manager" in
    auto|brew|brew_cask|apt|dnf|pacman|winget|scoop|choco|rustup|cargo|npm|pip|pipx|dotnet|opam|elan|ghcup|command)
      printf '%s' "$raw_manager"
      ;;
    brew-cask) printf 'brew_cask' ;;
    apt-get) printf 'apt' ;;
    chocolatey) printf 'choco' ;;
    pip3) printf 'pip' ;;
    *) return 1 ;;
  esac
}

while [ "$#" -gt 0 ]; do
  argument="$1"
  case "$argument" in
    --name|--language)
      if [ "$#" -lt 2 ]; then
        printf 'install-languages: missing value for %s\n' "$argument" >&2
        exit 2
      fi
      requested_names="$(append_comma_items "$requested_names" "$2")"
      shift 2
      ;;
    --name=*|--language=*)
      requested_names="$(append_comma_items "$requested_names" "${argument#*=}")"
      shift 1
      ;;
    --family)
      if [ "$#" -lt 2 ]; then
        printf 'install-languages: missing value for %s\n' "$argument" >&2
        exit 2
      fi
      requested_families="$(append_comma_items "$requested_families" "$2")"
      shift 2
      ;;
    --family=*)
      requested_families="$(append_comma_items "$requested_families" "${argument#*=}")"
      shift 1
      ;;
    --all)
      select_all=1
      shift 1
      ;;
    --check|--list)
      check_only=1
      shift 1
      ;;
    --dry-run)
      dry_run=1
      shift 1
      ;;
    --manager)
      if [ "$#" -lt 2 ]; then
        printf 'install-languages: missing value for %s\n' "$argument" >&2
        exit 2
      fi
      if ! preferred_manager="$(normalize_manager_name "$2")"; then
        printf 'install-languages: unknown package manager "%s"\n' "$2" >&2
        exit 2
      fi
      shift 2
      ;;
    --manager=*)
      raw_value="${argument#*=}"
      if ! preferred_manager="$(normalize_manager_name "$raw_value")"; then
        printf 'install-languages: unknown package manager "%s"\n' "$raw_value" >&2
        exit 2
      fi
      shift 1
      ;;
    --help|-h)
      show_help=1
      shift 1
      ;;
    *)
      printf 'install-languages: unknown option "%s"\n' "$argument" >&2
      print_usage >&2
      exit 2
      ;;
  esac
done

if [ "$show_help" -eq 1 ]; then
  print_usage
  exit 0
fi

if [ ! -f "$catalog_path" ]; then
  printf 'install-languages: missing toolchain catalog at %s\n' "$catalog_path" >&2
  exit 1
fi

if [ -z "$requested_names" ] && [ -z "$requested_families" ] && [ "$select_all" -eq 0 ]; then
  if [ "$check_only" -eq 1 ]; then
    select_all=1
  else
    print_usage >&2
    exit 2
  fi
fi

detect_operating_system() {
  kernel_name="$(uname -s 2>/dev/null || printf 'unknown')"
  case "$kernel_name" in
    Darwin*) printf 'macos' ;;
    Linux*) printf 'linux' ;;
    MINGW*|MSYS*|CYGWIN*) printf 'windows' ;;
    *) printf 'linux' ;;
  esac
}

operating_system="$(detect_operating_system)"

pip_command=""
if command -v pip3 >/dev/null 2>&1; then
  pip_command="pip3"
elif command -v pip >/dev/null 2>&1; then
  pip_command="pip"
fi

sudo_command=""
if [ "$operating_system" = "linux" ]; then
  current_user_id="$(id -u 2>/dev/null || printf '1')"
  if [ "$current_user_id" != "0" ] && command -v sudo >/dev/null 2>&1; then
    sudo_command="sudo"
  fi
fi

available_managers=""
register_manager_if_present() {
  manager_name="$1"
  executable_name="$2"
  if command -v "$executable_name" >/dev/null 2>&1; then
    if [ -z "$available_managers" ]; then
      available_managers="$manager_name"
    else
      available_managers="$available_managers $manager_name"
    fi
  fi
}

register_manager_if_present "brew" "brew"
register_manager_if_present "brew_cask" "brew"
register_manager_if_present "apt" "apt-get"
register_manager_if_present "dnf" "dnf"
register_manager_if_present "pacman" "pacman"
register_manager_if_present "winget" "winget"
register_manager_if_present "scoop" "scoop"
register_manager_if_present "choco" "choco"
register_manager_if_present "rustup" "rustup"
register_manager_if_present "cargo" "cargo"
register_manager_if_present "npm" "npm"
register_manager_if_present "pipx" "pipx"
if [ -n "$pip_command" ]; then
  if [ -z "$available_managers" ]; then
    available_managers="pip"
  else
    available_managers="$available_managers pip"
  fi
fi
register_manager_if_present "dotnet" "dotnet"
register_manager_if_present "opam" "opam"
register_manager_if_present "elan" "elan"
register_manager_if_present "ghcup" "ghcup"

manager_is_available() {
  target_manager="$1"
  case " $available_managers " in
    *" $target_manager "*) return 0 ;;
    *) return 1 ;;
  esac
}

emit_catalog_stream() {
  if command -v python3 >/dev/null 2>&1; then
    python3 - "$catalog_path" "$operating_system" <<'PY'
import json
import sys

catalog_file = sys.argv[1]
target_os = sys.argv[2]

def clean(value):
    return str(value).replace("\r", " ").replace("\n", " ")

with open(catalog_file, "r", encoding="utf-8") as handle:
    document = json.load(handle)

for entry in document.get("toolchains", []):
    print(f"ENTRY_SLUG {clean(entry['slug'])}")
    print(f"ENTRY_NAME {clean(entry['name'])}")
    print(f"ENTRY_FAMILY {clean(entry['family'])}")
    allow_nonzero = "1" if entry.get("probe_allow_nonzero") else "0"
    print(f"ENTRY_PROBE_ALLOW_NONZERO {allow_nonzero}")
    for probe_part in entry.get("probe", []):
        print(f"PROBE_ARG {clean(probe_part)}")
    for recipe in entry.get(target_os, []):
        print(f"RECIPE_START {clean(recipe['manager'])}")
        if recipe.get("package"):
            print(f"RECIPE_PACKAGE {clean(recipe['package'])}")
        if recipe.get("program"):
            print(f"RECIPE_PROGRAM {clean(recipe['program'])}")
        for extra_argument in recipe.get("arguments", []):
            print(f"RECIPE_ARG {clean(extra_argument)}")
        if recipe.get("note"):
            print(f"RECIPE_NOTE {clean(recipe['note'])}")
        print("RECIPE_END")
    if entry.get("manual"):
        print(f"ENTRY_MANUAL {clean(entry['manual'])}")
    print("ENTRY_END")
PY
    return 0
  fi

  if command -v jq >/dev/null 2>&1; then
    jq -r --arg target_os "$operating_system" '
      def clean: tostring | gsub("[\r\n]+"; " ");
      .toolchains[] |
      "ENTRY_SLUG \(.slug | clean)",
      "ENTRY_NAME \(.name | clean)",
      "ENTRY_FAMILY \(.family | clean)",
      "ENTRY_PROBE_ALLOW_NONZERO \(if .probe_allow_nonzero then "1" else "0" end)",
      ((.probe // [])[] | "PROBE_ARG \(. | clean)"),
      ((.[$target_os] // [])[] |
        "RECIPE_START \(.manager | clean)",
        (if .package then "RECIPE_PACKAGE \(.package | clean)" else empty end),
        (if .program then "RECIPE_PROGRAM \(.program | clean)" else empty end),
        ((.arguments // [])[] | "RECIPE_ARG \(. | clean)"),
        (if .note then "RECIPE_NOTE \(.note | clean)" else empty end),
        "RECIPE_END"
      ),
      (if .manual then "ENTRY_MANUAL \(.manual | clean)" else empty end),
      "ENTRY_END"
    ' "$catalog_path"
    return 0
  fi

  if command -v node >/dev/null 2>&1; then
    node - "$catalog_path" "$operating_system" <<'JS'
const fs = require('fs');
const catalogFile = process.argv[2];
const targetOs = process.argv[3];
const clean = (value) => String(value).replace(/[\r\n]+/g, ' ');
const document = JSON.parse(fs.readFileSync(catalogFile, 'utf8'));

for (const entry of document.toolchains || []) {
  console.log(`ENTRY_SLUG ${clean(entry.slug)}`);
  console.log(`ENTRY_NAME ${clean(entry.name)}`);
  console.log(`ENTRY_FAMILY ${clean(entry.family)}`);
  console.log(`ENTRY_PROBE_ALLOW_NONZERO ${entry.probe_allow_nonzero ? '1' : '0'}`);
  for (const probePart of entry.probe || []) {
    console.log(`PROBE_ARG ${clean(probePart)}`);
  }
  for (const recipe of entry[targetOs] || []) {
    console.log(`RECIPE_START ${clean(recipe.manager)}`);
    if (recipe.package) console.log(`RECIPE_PACKAGE ${clean(recipe.package)}`);
    if (recipe.program) console.log(`RECIPE_PROGRAM ${clean(recipe.program)}`);
    for (const extraArgument of recipe.arguments || []) {
      console.log(`RECIPE_ARG ${clean(extraArgument)}`);
    }
    if (recipe.note) console.log(`RECIPE_NOTE ${clean(recipe.note)}`);
    console.log('RECIPE_END');
  }
  if (entry.manual) console.log(`ENTRY_MANUAL ${clean(entry.manual)}`);
  console.log('ENTRY_END');
}
JS
    return 0
  fi

  printf 'install-languages: python3, jq, or node is required to parse %s\n' "$catalog_path" >&2
  return 1
}

catalog_stream="$(emit_catalog_stream)"

known_slugs=""
known_families=""
while IFS= read -r stream_line <&3; do
  case "$stream_line" in
    "ENTRY_SLUG "*)
      slug_value="${stream_line#ENTRY_SLUG }"
      known_slugs="$known_slugs $slug_value"
      ;;
    "ENTRY_FAMILY "*)
      family_value="${stream_line#ENTRY_FAMILY }"
      case " $known_families " in
        *" $family_value "*) ;;
        *)
          if [ -z "$known_families" ]; then
            known_families="$family_value"
          else
            known_families="$known_families $family_value"
          fi
          ;;
      esac
      ;;
  esac
done 3<<EOF
$catalog_stream
EOF

validation_failed=0
if [ -n "$requested_names" ]; then
  for requested_slug in $requested_names; do
    case " $known_slugs " in
      *" $requested_slug "*) ;;
      *)
        if [ -d "$repository_directory/base/$requested_slug" ]; then
          printf 'install-languages: "%s" exists in base/ but has no toolchain recipe in base/toolchains.json\n' "$requested_slug" >&2
        else
          printf 'install-languages: unknown language "%s"\n' "$requested_slug" >&2
        fi
        validation_failed=1
        ;;
    esac
  done
fi

if [ -n "$requested_families" ]; then
  for requested_family in $requested_families; do
    case " $known_families " in
      *" $requested_family "*) ;;
      *)
        printf 'install-languages: unknown family "%s" (available: %s)\n' "$requested_family" "$known_families" >&2
        validation_failed=1
        ;;
    esac
  done
fi

if [ "$validation_failed" -ne 0 ]; then
  exit 2
fi

entry_matches_selection() {
  candidate_slug="$1"
  candidate_family="$2"
  if [ "$select_all" -eq 1 ]; then
    return 0
  fi
  if [ -n "$requested_names" ]; then
    case " $requested_names " in
      *" $candidate_slug "*) return 0 ;;
    esac
  fi
  if [ -n "$requested_families" ]; then
    case " $requested_families " in
      *" $candidate_family "*) return 0 ;;
    esac
  fi
  return 1
}

run_probe_arguments() {
  case "$probe_argument_count" in
    1) "$probe_argument_0" < /dev/null 2>&1 ;;
    2) "$probe_argument_0" "$probe_argument_1" < /dev/null 2>&1 ;;
    3) "$probe_argument_0" "$probe_argument_1" "$probe_argument_2" < /dev/null 2>&1 ;;
    4) "$probe_argument_0" "$probe_argument_1" "$probe_argument_2" "$probe_argument_3" < /dev/null 2>&1 ;;
    5) "$probe_argument_0" "$probe_argument_1" "$probe_argument_2" "$probe_argument_3" "$probe_argument_4" < /dev/null 2>&1 ;;
    6) "$probe_argument_0" "$probe_argument_1" "$probe_argument_2" "$probe_argument_3" "$probe_argument_4" "$probe_argument_5" < /dev/null 2>&1 ;;
    *) return 1 ;;
  esac
}

probe_entry_version() {
  detected_version=""
  if [ "$probe_argument_count" -eq 0 ] || [ -z "$probe_argument_0" ]; then
    return 1
  fi
  if ! command -v "$probe_argument_0" >/dev/null 2>&1; then
    return 1
  fi
  probe_status=0
  probe_output="$(run_probe_arguments)" || probe_status=$?
  if [ "$probe_status" -ne 0 ] && [ "$entry_probe_allow_nonzero" -ne 1 ]; then
    return 1
  fi
  first_non_empty=""
  while IFS= read -r output_line <&4; do
    trimmed_line="$(printf '%s' "$output_line" | sed 's/^[[:space:]]*//;s/[[:space:]]*$//')"
    if [ -n "$trimmed_line" ]; then
      first_non_empty="$trimmed_line"
      break
    fi
  done 4<<EOF
$probe_output
EOF
  if [ -z "$first_non_empty" ]; then
    first_non_empty="installed"
  fi
  detected_version="$(printf '%s' "$first_non_empty" | cut -c1-72)"
  return 0
}

recipe_matches_preference() {
  candidate_manager="$1"
  if [ "$preferred_manager" = "auto" ]; then
    return 0
  fi
  if [ "$preferred_manager" = "$candidate_manager" ]; then
    return 0
  fi
  if [ "$preferred_manager" = "brew" ] && [ "$candidate_manager" = "brew_cask" ]; then
    return 0
  fi
  return 1
}

recipe_is_executable_now() {
  candidate_manager="$1"
  candidate_program="$2"
  if [ "$candidate_manager" = "command" ]; then
    [ -n "$candidate_program" ] && command -v "$candidate_program" >/dev/null 2>&1
    return $?
  fi
  manager_is_available "$candidate_manager"
}

format_recipe_command() {
  target_manager="$1"
  target_package="$2"
  target_program="$3"
  target_argument_count="$4"
  target_argument_0="$5"
  target_argument_1="$6"
  target_argument_2="$7"
  target_argument_3="$8"

  prefix=""
  case "$target_manager" in
    brew) prefix="brew install $target_package" ;;
    brew_cask) prefix="brew install --cask $target_package" ;;
    apt)
      if [ -n "$sudo_command" ]; then
        prefix="$sudo_command apt-get install $target_package"
      else
        prefix="apt-get install $target_package"
      fi
      ;;
    dnf)
      if [ -n "$sudo_command" ]; then
        prefix="$sudo_command dnf install $target_package"
      else
        prefix="dnf install $target_package"
      fi
      ;;
    pacman)
      if [ -n "$sudo_command" ]; then
        prefix="$sudo_command pacman -S $target_package"
      else
        prefix="pacman -S $target_package"
      fi
      ;;
    winget) prefix="winget install --id $target_package --exact" ;;
    scoop) prefix="scoop install $target_package" ;;
    choco) prefix="choco install $target_package" ;;
    rustup) prefix="rustup toolchain install $target_package" ;;
    cargo) prefix="cargo install $target_package" ;;
    npm) prefix="npm install -g $target_package" ;;
    pip) prefix="${pip_command:-pip3} install --user $target_package" ;;
    pipx) prefix="pipx install $target_package" ;;
    dotnet) prefix="dotnet tool install --global $target_package" ;;
    opam) prefix="opam install $target_package" ;;
    elan) prefix="elan toolchain install $target_package" ;;
    ghcup) prefix="ghcup install $target_package" ;;
    command) prefix="$target_program" ;;
    *) prefix="$target_manager $target_package" ;;
  esac

  case "$target_argument_count" in
    0) printf '%s' "$prefix" ;;
    1) printf '%s %s' "$prefix" "$target_argument_0" ;;
    2) printf '%s %s %s' "$prefix" "$target_argument_0" "$target_argument_1" ;;
    3) printf '%s %s %s %s' "$prefix" "$target_argument_0" "$target_argument_1" "$target_argument_2" ;;
    *) printf '%s %s %s %s %s' "$prefix" "$target_argument_0" "$target_argument_1" "$target_argument_2" "$target_argument_3" ;;
  esac
}

execute_recipe_command() {
  target_manager="$1"
  target_package="$2"
  target_program="$3"
  target_argument_count="$4"
  target_argument_0="$5"
  target_argument_1="$6"
  target_argument_2="$7"
  target_argument_3="$8"

  case "$target_manager" in
    brew) brew install "$target_package" ;;
    brew_cask) brew install --cask "$target_package" ;;
    apt)
      if [ -n "$sudo_command" ]; then
        "$sudo_command" apt-get install "$target_package"
      else
        apt-get install "$target_package"
      fi
      ;;
    dnf)
      if [ -n "$sudo_command" ]; then
        "$sudo_command" dnf install "$target_package"
      else
        dnf install "$target_package"
      fi
      ;;
    pacman)
      if [ -n "$sudo_command" ]; then
        "$sudo_command" pacman -S "$target_package"
      else
        pacman -S "$target_package"
      fi
      ;;
    winget) winget install --id "$target_package" --exact ;;
    scoop) scoop install "$target_package" ;;
    choco) choco install "$target_package" ;;
    rustup) rustup toolchain install "$target_package" ;;
    cargo) cargo install "$target_package" ;;
    npm) npm install -g "$target_package" ;;
    pip) "${pip_command:-pip3}" install --user "$target_package" ;;
    pipx) pipx install "$target_package" ;;
    dotnet) dotnet tool install --global "$target_package" ;;
    opam) opam install "$target_package" ;;
    elan) elan toolchain install "$target_package" ;;
    ghcup) ghcup install "$target_package" ;;
    command)
      case "$target_argument_count" in
        0) "$target_program" ;;
        1) "$target_program" "$target_argument_0" ;;
        2) "$target_program" "$target_argument_0" "$target_argument_1" ;;
        3) "$target_program" "$target_argument_0" "$target_argument_1" "$target_argument_2" ;;
        4) "$target_program" "$target_argument_0" "$target_argument_1" "$target_argument_2" "$target_argument_3" ;;
        *) return 1 ;;
      esac
      ;;
    *) return 1 ;;
  esac
}

display_managers=""
for detected_manager in $available_managers; do
  if [ "$detected_manager" = "brew_cask" ]; then
    continue
  fi
  if [ -z "$display_managers" ]; then
    display_managers="$detected_manager"
  else
    display_managers="$display_managers, $detected_manager"
  fi
done
if [ -z "$display_managers" ]; then
  display_managers="none detected"
fi

printf 'Platform: %s | Package managers: %s | Preferred: %s\n' "$operating_system" "$display_managers" "$preferred_manager"
printf 'Families: %s\n\n' "$known_families"

count_already_installed=0
count_installed=0
count_would_install=0
count_missing_manager=0
count_manual=0
count_failed=0
count_selected=0

reset_entry_state() {
  entry_slug=""
  entry_name=""
  entry_family=""
  entry_probe_allow_nonzero=0
  entry_manual=""
  probe_argument_count=0
  probe_argument_0=""
  probe_argument_1=""
  probe_argument_2=""
  probe_argument_3=""
  probe_argument_4=""
  probe_argument_5=""
  selected_recipe_found=0
  selected_manager=""
  selected_package=""
  selected_program=""
  selected_note=""
  selected_argument_count=0
  selected_argument_0=""
  selected_argument_1=""
  selected_argument_2=""
  selected_argument_3=""
  fallback_recipe_found=0
  fallback_manager=""
  fallback_package=""
  fallback_program=""
  fallback_note=""
  fallback_argument_count=0
  fallback_argument_0=""
  fallback_argument_1=""
  fallback_argument_2=""
  fallback_argument_3=""
  reset_recipe_state
}

reset_recipe_state() {
  recipe_manager=""
  recipe_package=""
  recipe_program=""
  recipe_note=""
  recipe_argument_count=0
  recipe_argument_0=""
  recipe_argument_1=""
  recipe_argument_2=""
  recipe_argument_3=""
}

finalize_recipe() {
  if ! recipe_matches_preference "$recipe_manager"; then
    return 0
  fi
  if [ "$fallback_recipe_found" -eq 0 ]; then
    fallback_recipe_found=1
    fallback_manager="$recipe_manager"
    fallback_package="$recipe_package"
    fallback_program="$recipe_program"
    fallback_note="$recipe_note"
    fallback_argument_count="$recipe_argument_count"
    fallback_argument_0="$recipe_argument_0"
    fallback_argument_1="$recipe_argument_1"
    fallback_argument_2="$recipe_argument_2"
    fallback_argument_3="$recipe_argument_3"
  fi
  if [ "$selected_recipe_found" -eq 0 ] && recipe_is_executable_now "$recipe_manager" "$recipe_program"; then
    selected_recipe_found=1
    selected_manager="$recipe_manager"
    selected_package="$recipe_package"
    selected_program="$recipe_program"
    selected_note="$recipe_note"
    selected_argument_count="$recipe_argument_count"
    selected_argument_0="$recipe_argument_0"
    selected_argument_1="$recipe_argument_1"
    selected_argument_2="$recipe_argument_2"
    selected_argument_3="$recipe_argument_3"
  fi
}

process_current_entry() {
  if ! entry_matches_selection "$entry_slug" "$entry_family"; then
    return 0
  fi
  count_selected=$((count_selected + 1))

  if probe_entry_version; then
    count_already_installed=$((count_already_installed + 1))
    if [ "$check_only" -eq 1 ]; then
      printf '  INSTALLED   %-20s %-11s %s\n' "$entry_slug" "$entry_family" "$detected_version"
    else
      printf '  SKIP        %-20s already installed (%s)\n' "$entry_slug" "$detected_version"
    fi
    return 0
  fi

  if [ "$selected_recipe_found" -eq 1 ]; then
    formatted_command="$(format_recipe_command \
      "$selected_manager" "$selected_package" "$selected_program" "$selected_argument_count" \
      "$selected_argument_0" "$selected_argument_1" "$selected_argument_2" "$selected_argument_3")"
    if [ "$check_only" -eq 1 ]; then
      count_would_install=$((count_would_install + 1))
      printf '  MISSING     %-20s %-11s %s\n' "$entry_slug" "$entry_family" "$formatted_command"
      return 0
    fi
    if [ "$dry_run" -eq 1 ]; then
      count_would_install=$((count_would_install + 1))
      printf '  DRY-RUN     %-20s %s\n' "$entry_slug" "$formatted_command"
      if [ -n "$selected_note" ]; then
        printf '              %-20s note: %s\n' "" "$selected_note"
      fi
      return 0
    fi
    printf '  INSTALL     %-20s %s\n' "$entry_slug" "$formatted_command"
    if execute_recipe_command \
      "$selected_manager" "$selected_package" "$selected_program" "$selected_argument_count" \
      "$selected_argument_0" "$selected_argument_1" "$selected_argument_2" "$selected_argument_3"; then
      count_installed=$((count_installed + 1))
      if [ -n "$selected_note" ]; then
        printf '  NOTE        %-20s %s\n' "$entry_slug" "$selected_note"
      fi
    else
      count_failed=$((count_failed + 1))
      printf '  FAILED      %-20s command exited non-zero: %s\n' "$entry_slug" "$formatted_command" >&2
    fi
    return 0
  fi

  if [ "$fallback_recipe_found" -eq 1 ]; then
    formatted_command="$(format_recipe_command \
      "$fallback_manager" "$fallback_package" "$fallback_program" "$fallback_argument_count" \
      "$fallback_argument_0" "$fallback_argument_1" "$fallback_argument_2" "$fallback_argument_3")"
    count_missing_manager=$((count_missing_manager + 1))
    if [ "$check_only" -eq 1 ]; then
      printf '  NO-MANAGER  %-20s %-11s requires %s (%s)\n' "$entry_slug" "$entry_family" "$fallback_manager" "$formatted_command"
    elif [ "$dry_run" -eq 1 ]; then
      printf '  NO-MANAGER  %-20s requires %s (%s)\n' "$entry_slug" "$fallback_manager" "$formatted_command"
    else
      printf '  SKIP        %-20s requires %s (%s)\n' "$entry_slug" "$fallback_manager" "$formatted_command"
    fi
    return 0
  fi

  count_manual=$((count_manual + 1))
  manual_detail="$entry_manual"
  if [ -z "$manual_detail" ]; then
    if [ "$preferred_manager" != "auto" ]; then
      manual_detail="no $preferred_manager recipe on $operating_system"
    else
      manual_detail="no automated recipe on $operating_system"
    fi
  fi
  if [ "$check_only" -eq 1 ]; then
    printf '  MANUAL      %-20s %-11s %s\n' "$entry_slug" "$entry_family" "$manual_detail"
  else
    printf '  MANUAL      %-20s %s\n' "$entry_slug" "$manual_detail"
  fi
}

reset_entry_state
while IFS= read -r stream_line <&3; do
  case "$stream_line" in
    "ENTRY_SLUG "*)
      reset_entry_state
      entry_slug="${stream_line#ENTRY_SLUG }"
      ;;
    "ENTRY_NAME "*)
      entry_name="${stream_line#ENTRY_NAME }"
      ;;
    "ENTRY_FAMILY "*)
      entry_family="${stream_line#ENTRY_FAMILY }"
      ;;
    "ENTRY_PROBE_ALLOW_NONZERO "*)
      entry_probe_allow_nonzero="${stream_line#ENTRY_PROBE_ALLOW_NONZERO }"
      ;;
    "PROBE_ARG "*)
      value="${stream_line#PROBE_ARG }"
      case "$probe_argument_count" in
        0) probe_argument_0="$value" ;;
        1) probe_argument_1="$value" ;;
        2) probe_argument_2="$value" ;;
        3) probe_argument_3="$value" ;;
        4) probe_argument_4="$value" ;;
        5) probe_argument_5="$value" ;;
      esac
      probe_argument_count=$((probe_argument_count + 1))
      ;;
    "RECIPE_START "*)
      reset_recipe_state
      recipe_manager="${stream_line#RECIPE_START }"
      ;;
    "RECIPE_PACKAGE "*)
      recipe_package="${stream_line#RECIPE_PACKAGE }"
      ;;
    "RECIPE_PROGRAM "*)
      recipe_program="${stream_line#RECIPE_PROGRAM }"
      ;;
    "RECIPE_ARG "*)
      value="${stream_line#RECIPE_ARG }"
      case "$recipe_argument_count" in
        0) recipe_argument_0="$value" ;;
        1) recipe_argument_1="$value" ;;
        2) recipe_argument_2="$value" ;;
        3) recipe_argument_3="$value" ;;
      esac
      recipe_argument_count=$((recipe_argument_count + 1))
      ;;
    "RECIPE_NOTE "*)
      recipe_note="${stream_line#RECIPE_NOTE }"
      ;;
    "RECIPE_END")
      finalize_recipe
      ;;
    "ENTRY_MANUAL "*)
      entry_manual="${stream_line#ENTRY_MANUAL }"
      ;;
    "ENTRY_END")
      process_current_entry
      ;;
  esac
done 3<<EOF
$catalog_stream
EOF

printf '\n'
if [ "$check_only" -eq 1 ]; then
  printf 'Summary: %d installed, %d missing (auto-installable), %d missing package manager, %d manual (%d total)\n' \
    "$count_already_installed" "$count_would_install" "$count_missing_manager" "$count_manual" "$count_selected"
elif [ "$dry_run" -eq 1 ]; then
  printf 'Dry run summary: %d already installed, %d would install, %d missing package manager, %d manual (%d total)\n' \
    "$count_already_installed" "$count_would_install" "$count_missing_manager" "$count_manual" "$count_selected"
else
  skipped_total=$((count_missing_manager + count_manual))
  printf 'Summary: %d already installed, %d installed, %d skipped/manual, %d failed\n' \
    "$count_already_installed" "$count_installed" "$skipped_total" "$count_failed"
fi

if [ "$count_failed" -gt 0 ]; then
  exit 1
fi
exit 0

#!/usr/bin/env sh
# Cross-platform language toolchain installer for codework (macOS, Linux, Git Bash/WSL).
# Zero external dependencies: works on a bare machine without Rust, Node, or Python.

set -eu

SCRIPT_DIRECTORY="$(CDPATH= cd -- "$(dirname -- "$0")" && pwd)"
INSTALL_DIRECTORY="$SCRIPT_DIRECTORY/install"

REQUESTED_NAMES=""
REQUESTED_FAMILIES=""
SELECT_ALL=0
CHECK_ONLY=0
LIST_ONLY=0
DRY_RUN=0
ASSUME_YES=0
PREFERRED_MANAGER="auto"
SHOW_HELP=0

print_usage() {
  cat <<'USAGE'
usage:
  sh task/install.sh --name <slug[,slug2,...]> [--dry-run] [--yes] [--manager <manager>]
  sh task/install.sh --family <family[,family2,...]> [--dry-run] [--yes] [--manager <manager>]
  sh task/install.sh --all [--dry-run] [--yes] [--manager <manager>]
  sh task/install.sh --check [--name <slugs>] [--family <families>]
  sh task/install.sh --list [--family <families>]

options:
  --name <slugs>        Comma-separated language slugs to install or check (repeatable)
  --language <slugs>    Alias for --name
  --family <families>   Filter by family (systems, scripting, jvm-dotnet, functional, data-domain)
  --all                 Select every registered language
  --check               Probe installed versions and show missing install commands
  --list                List all registered languages and their install commands
  --dry-run             Print exact commands without executing them
  --yes                 Pass non-interactive confirmation flags (apt -y, dnf -y, pacman --noconfirm)
  --manager <name>      Override package manager (auto, brew, apt, dnf, pacman)
  --help, -h            Show this help message
USAGE
}

append_comma_items() {
  current_list="$1"
  normalized="$(printf '%s' "$2" | tr '[:upper:]' '[:lower:]')"
  old_ifs="$IFS"
  IFS=","
  set -f
  for item in $normalized; do
    trimmed="$(printf '%s' "$item" | tr -d '[:space:]')"
    if [ -n "$trimmed" ]; then
      case " $current_list " in
        *" $trimmed "*) ;;
        *) current_list="${current_list:+$current_list }$trimmed" ;;
      esac
    fi
  done
  set +f
  IFS="$old_ifs"
  printf '%s' "$current_list"
}

while [ "$#" -gt 0 ]; do
  case "$1" in
    --name|--language)
      [ "$#" -ge 2 ] || { printf 'install: missing value for %s\n' "$1" >&2; exit 2; }
      REQUESTED_NAMES="$(append_comma_items "$REQUESTED_NAMES" "$2")"; shift 2 ;;
    --name=*|--language=*)
      REQUESTED_NAMES="$(append_comma_items "$REQUESTED_NAMES" "${1#*=}")"; shift 1 ;;
    --family)
      [ "$#" -ge 2 ] || { printf 'install: missing value for %s\n' "$1" >&2; exit 2; }
      REQUESTED_FAMILIES="$(append_comma_items "$REQUESTED_FAMILIES" "$2")"; shift 2 ;;
    --family=*)
      REQUESTED_FAMILIES="$(append_comma_items "$REQUESTED_FAMILIES" "${1#*=}")"; shift 1 ;;
    --manager)
      [ "$#" -ge 2 ] || { printf 'install: missing value for %s\n' "$1" >&2; exit 2; }
      PREFERRED_MANAGER="$(printf '%s' "$2" | tr '[:upper:]' '[:lower:]')"; shift 2 ;;
    --manager=*)
      PREFERRED_MANAGER="$(printf '%s' "${1#*=}" | tr '[:upper:]' '[:lower:]')"; shift 1 ;;
    --all) SELECT_ALL=1; shift 1 ;;
    --check) CHECK_ONLY=1; shift 1 ;;
    --list) LIST_ONLY=1; shift 1 ;;
    --dry-run) DRY_RUN=1; shift 1 ;;
    --yes) ASSUME_YES=1; shift 1 ;;
    --help|-h) SHOW_HELP=1; shift 1 ;;
    *)
      printf 'install: unknown option "%s"\n' "$1" >&2
      print_usage >&2
      exit 2 ;;
  esac
done

if [ "$SHOW_HELP" -eq 1 ]; then
  print_usage
  exit 0
fi

case "$PREFERRED_MANAGER" in
  auto|brew|apt|dnf|pacman) ;;
  *)
    printf 'install: unknown package manager "%s" (expected auto, brew, apt, dnf, pacman)\n' "$PREFERRED_MANAGER" >&2
    exit 2 ;;
esac

if [ -z "$REQUESTED_NAMES" ] && [ -z "$REQUESTED_FAMILIES" ] && [ "$SELECT_ALL" -eq 0 ]; then
  if [ "$CHECK_ONLY" -eq 1 ] || [ "$LIST_ONLY" -eq 1 ]; then
    SELECT_ALL=1
  else
    print_usage >&2
    exit 2
  fi
fi

. "$INSTALL_DIRECTORY/common.sh"
detect_platform

for language_file in "$INSTALL_DIRECTORY"/languages/*.sh; do
  . "$language_file"
done

known_slugs=""
known_families=""
while IFS="|" read -r slug family _rest <&3; do
  [ -n "$slug" ] || continue
  known_slugs="$known_slugs $slug"
  case " $known_families " in
    *" $family "*) ;;
    *) known_families="${known_families:+$known_families }$family" ;;
  esac
done 3<<EOF
$LANGUAGE_REGISTRY
EOF

validation_failed=0
for name in $REQUESTED_NAMES; do
  case " $known_slugs " in
    *" $name "*) ;;
    *) printf 'install: unknown language "%s"\n' "$name" >&2; validation_failed=1 ;;
  esac
done
for family in $REQUESTED_FAMILIES; do
  case " $known_families " in
    *" $family "*) ;;
    *) printf 'install: unknown family "%s" (available: %s)\n' "$family" "$known_families" >&2; validation_failed=1 ;;
  esac
done
[ "$validation_failed" -eq 0 ] || exit 2

printf 'Platform: %s | Package manager: %s | Families: %s\n\n' \
  "$OPERATING_SYSTEM" "$PACKAGE_MANAGER" "$known_families"

count_already_present=0
count_installed=0
count_planned=0
count_skipped=0
count_manual=0
count_failed=0

while IFS="|" read -r slug family kind probe field1 field2 field3 field4 <&3; do
  [ -n "$slug" ] || continue
  if [ "$SELECT_ALL" -eq 0 ]; then
    matched=0
    case " $REQUESTED_NAMES " in *" $slug "*) matched=1 ;; esac
    case " $REQUESTED_FAMILIES " in *" $family "*) matched=1 ;; esac
    [ "$matched" -eq 1 ] || continue
  fi

  if [ "$LIST_ONLY" -eq 1 ] && [ "$CHECK_ONLY" -eq 0 ]; then
    case "$kind" in
      package)
        spec="$(select_table_spec "$field1" "$field2" "$field3" "$field4")"
        printf '  %-20s %-11s %s\n' "$slug" "$family" "$(describe_table_spec "$spec")"
        [ "$spec" = "-" ] && count_skipped=$((count_skipped + 1)) || count_planned=$((count_planned + 1))
        ;;
      custom)
        printf '  %-20s %-11s %s\n' "$slug" "$family" "$field2"
        count_planned=$((count_planned + 1))
        ;;
      manual)
        printf '  %-20s %-11s manual: %s\n' "$slug" "$family" "$field1"
        count_manual=$((count_manual + 1))
        ;;
    esac
    continue
  fi

  if probe_language "$probe"; then
    count_already_present=$((count_already_present + 1))
    if [ "$CHECK_ONLY" -eq 1 ]; then
      printf '  INSTALLED   %-20s %-11s %s\n' "$slug" "$family" "$DETECTED_VERSION"
    else
      printf '  SKIP        %-20s already installed (%s)\n' "$slug" "$DETECTED_VERSION"
    fi
    continue
  fi

  if [ "$CHECK_ONLY" -eq 1 ]; then
    case "$kind" in
      package)
        spec="$(select_table_spec "$field1" "$field2" "$field3" "$field4")"
        if [ "$spec" = "-" ]; then
          count_skipped=$((count_skipped + 1))
          printf '  SKIP        %-20s %-11s unavailable on %s\n' "$slug" "$family" "$PACKAGE_MANAGER"
        else
          count_planned=$((count_planned + 1))
          printf '  MISSING     %-20s %-11s %s\n' "$slug" "$family" "$(describe_table_spec "$spec")"
        fi
        ;;
      custom)
        count_planned=$((count_planned + 1))
        printf '  MISSING     %-20s %-11s %s\n' "$slug" "$family" "$field2"
        ;;
      manual)
        count_manual=$((count_manual + 1))
        printf '  MANUAL      %-20s %-11s %s\n' "$slug" "$family" "$field1"
        ;;
    esac
    continue
  fi

  case "$kind" in
    manual)
      count_manual=$((count_manual + 1))
      printf '  MANUAL      %-20s %s\n' "$slug" "$field1"
      ;;
    package)
      spec="$(select_table_spec "$field1" "$field2" "$field3" "$field4")"
      if [ "$spec" = "-" ]; then
        count_skipped=$((count_skipped + 1))
        printf '  SKIP        %-20s unavailable on %s\n' "$slug" "$PACKAGE_MANAGER"
      else
        if [ "$DRY_RUN" -eq 1 ]; then
          printf '  DRY-RUN     %s\n' "$slug"
        else
          printf '  INSTALL     %s\n' "$slug"
        fi
        status=0
        install_from_table "$field1" "$field2" "$field3" "$field4" || status=$?
        if [ "$status" -eq 0 ]; then
          [ "$DRY_RUN" -eq 1 ] && count_planned=$((count_planned + 1)) || count_installed=$((count_installed + 1))
        elif [ "$status" -eq 10 ]; then
          count_skipped=$((count_skipped + 1))
          printf '  SKIP        %-20s required manager not found for %s\n' "$slug" "$spec"
        else
          count_failed=$((count_failed + 1))
          printf '  FAILED      %-20s exit code %d\n' "$slug" "$status" >&2
        fi
      fi
      ;;
    custom)
      if [ "$DRY_RUN" -eq 1 ]; then
        printf '  DRY-RUN     %s (%s)\n' "$slug" "$field2"
      else
        printf '  INSTALL     %s (%s)\n' "$slug" "$field2"
      fi
      status=0
      "$field1" || status=$?
      if [ "$status" -eq 0 ]; then
        [ "$DRY_RUN" -eq 1 ] && count_planned=$((count_planned + 1)) || count_installed=$((count_installed + 1))
      elif [ "$status" -eq 10 ]; then
        count_skipped=$((count_skipped + 1))
        printf '  SKIP        %-20s no supported package manager on %s\n' "$slug" "$OPERATING_SYSTEM"
      else
        count_failed=$((count_failed + 1))
        printf '  FAILED      %-20s exit code %d\n' "$slug" "$status" >&2
      fi
      ;;
  esac
done 3<<EOF
$LANGUAGE_REGISTRY
EOF

printf '\n'
if [ "$LIST_ONLY" -eq 1 ] && [ "$CHECK_ONLY" -eq 0 ]; then
  printf 'Summary: %d installable, %d skipped/unavailable, %d manual\n' "$count_planned" "$count_skipped" "$count_manual"
elif [ "$CHECK_ONLY" -eq 1 ]; then
  printf 'Summary: %d installed, %d missing, %d skipped/unavailable, %d manual\n' \
    "$count_already_present" "$count_planned" "$count_skipped" "$count_manual"
elif [ "$DRY_RUN" -eq 1 ]; then
  printf 'Dry run summary: %d already present, %d would install, %d skipped, %d manual\n' \
    "$count_already_present" "$count_planned" "$count_skipped" "$count_manual"
else
  printf 'Summary: %d installed, %d already present, %d skipped, %d manual, %d failed\n' \
    "$count_installed" "$count_already_present" "$count_skipped" "$count_manual" "$count_failed"
fi

[ "$count_failed" -eq 0 ]

#!/usr/bin/env python3
"""Minimal cross-platform language toolchain installer for codework.

Reads base/toolchains.toml using Python's built-in tomllib (zero third-party
dependencies) and prints every command before running it.

Usage:
  python3 task/install.py --name go,rust,zig
  python3 task/install.py --family systems
  python3 task/install.py --all [--check] [--list] [--dry-run] [--yes]
"""

from __future__ import annotations

import argparse
import os
from pathlib import Path
import platform
import shlex
import shutil
import subprocess
import sys

if sys.version_info < (3, 11):
    sys.exit("Python 3.11+ is required (uses standard library tomllib).")

import tomllib

TOOLCHAINS_PATH = Path(__file__).resolve().parent.parent / "base" / "toolchains.toml"
SYSTEM_MANAGERS = {
    "darwin": ["brew"],
    "linux": ["apt", "dnf", "pacman"],
    "windows": ["winget", "scoop", "choco"],
}
LANGUAGE_MANAGERS = ["rustup", "ghcup", "elan"]
ECOSYSTEM_MANAGERS = ["cargo", "npm", "pipx", "pip", "opam", "dotnet"]
MANAGER_BINARIES = {"apt": "apt-get", "pip": "pip3"}


def has_command(name: str) -> bool:
    return shutil.which(MANAGER_BINARIES.get(name, name)) is not None


def detect_manager(operating_system: str, requested: str) -> str:
    if requested != "auto":
        return requested
    for candidate in SYSTEM_MANAGERS.get(operating_system, []):
        if has_command(candidate):
            return candidate
    if has_command("brew"):
        return "brew"
    return "none"


def pick_recipe(entry: dict, operating_system: str, system_manager: str) -> tuple[str, str | list[str]]:
    if system_manager != "none":
        if system_manager in entry:
            return system_manager, entry[system_manager]
        if system_manager == "brew" and "brew_cask" in entry:
            return "brew_cask", entry["brew_cask"]

    for manager in LANGUAGE_MANAGERS:
        if manager in entry and has_command(manager):
            return manager, entry[manager]

    for manager in ECOSYSTEM_MANAGERS:
        if manager in entry:
            return manager, entry[manager]

    if operating_system == "darwin" and entry.get("macos_command"):
        return "command", entry["macos_command"]
    if operating_system in ("darwin", "linux") and "unix_script" in entry:
        return "script", entry["unix_script"]
    if "manual" in entry:
        return "manual", entry["manual"]
    return "none", ""


def build_command(manager: str, target: str | list[str], accept_prompts: bool) -> list[str] | None:
    if manager == "command" and isinstance(target, list):
        return target
    packages = target if isinstance(target, list) else [str(target)]
    package = packages[0]
    yes_flag = ["-y"] if accept_prompts else []
    commands: dict[str, list[str]] = {
        "brew": ["brew", "install", *packages],
        "brew_cask": ["brew", "install", "--cask", *packages],
        "apt": ["apt-get", "install", *yes_flag, *packages],
        "dnf": ["dnf", "install", *yes_flag, *packages],
        "pacman": ["pacman", "-S", *(["--noconfirm"] if accept_prompts else []), *packages],
        "winget": [
            "winget", "install", "--id", package, "--exact",
            *(["--accept-package-agreements", "--accept-source-agreements"] if accept_prompts else []),
        ],
        "scoop": ["scoop", "install", *packages],
        "choco": ["choco", "install", *yes_flag, *packages],
        "rustup": ["rustup", "toolchain", "install", package],
        "ghcup": ["ghcup", "install", package],
        "elan": ["elan", "toolchain", "install", package],
        "cargo": ["cargo", "install", *packages],
        "npm": ["npm", "install", "-g", *packages],
        "pipx": ["pipx", "install", package],
        "pip": ["pip3" if has_command("pip3") else "pip", "install", "--user", *packages],
        "opam": ["opam", "install", *yes_flag, *packages],
        "dotnet": ["dotnet", "tool", "install", "--global", package],
    }
    return commands.get(manager)


def run_command(command: list[str], dry_run: bool, needs_sudo: bool = False, noninteractive: bool = False) -> None:
    is_root = getattr(os, "geteuid", lambda: 0)() == 0
    prefix: list[str] = []
    if needs_sudo and not is_root and has_command("sudo"):
        prefix.append("sudo")
    if noninteractive:
        prefix.extend(["env", "DEBIAN_FRONTEND=noninteractive"])
    full_command = [*prefix, *command]
    print(f"  $ {shlex.join(full_command)}")
    if not dry_run:
        resolved = shutil.which(full_command[0]) or full_command[0]
        subprocess.run([resolved, *full_command[1:]], check=True)


def run_install_script(url: str, dry_run: bool) -> None:
    curl = ["curl", "--proto", "=https", "--tlsv1.2", "-fsSL", url]
    print(f"  $ {shlex.join(curl)} | sh")
    if dry_run:
        return
    downloaded = subprocess.run(curl, check=True, capture_output=True)
    subprocess.run(["sh"], input=downloaded.stdout, check=True)


def split_values(raw_values: list[str]) -> set[str]:
    result: set[str] = set()
    for raw in raw_values:
        for item in raw.split(","):
            cleaned = item.strip().lower()
            if cleaned:
                result.add(cleaned)
    return result


def parse_arguments() -> argparse.Namespace:
    parser = argparse.ArgumentParser(description="Install language toolchains from base/toolchains.toml.")
    parser.add_argument("--name", "--language", dest="names", action="append", default=[], help="Comma-separated language slugs")
    parser.add_argument("--family", dest="families", action="append", default=[], help="Comma-separated families")
    parser.add_argument("--manager", default="auto", help="Override system package manager")
    parser.add_argument("--all", action="store_true", help="Select every registered toolchain")
    parser.add_argument("--check", action="store_true", help="Report installed and missing toolchains")
    parser.add_argument("--list", action="store_true", help="List matching toolchains and resolved recipes")
    parser.add_argument("--dry-run", action="store_true", help="Print commands without running them")
    parser.add_argument("--yes", action="store_true", help="Pass non-interactive confirmation flags")
    parser.add_argument("--continue-on-error", action="store_true", help="Continue installing remaining languages if one fails")
    return parser.parse_args()


def main() -> int:
    arguments = parse_arguments()
    names = split_values(arguments.names)
    families = split_values(arguments.families)
    select_all = arguments.all or (not names and not families and (arguments.check or arguments.list))

    if not names and not families and not select_all:
        print("Pass --name go,rust,zig, --family systems, or --all (or --list / --check).", file=sys.stderr)
        return 2

    toolchains = tomllib.loads(TOOLCHAINS_PATH.read_text(encoding="utf-8"))
    unknown = sorted(names - set(toolchains.keys()))
    if unknown:
        print(f"Unknown language slug(s): {', '.join(unknown)}", file=sys.stderr)
        return 2

    operating_system = platform.system().lower()
    system_manager = detect_manager(operating_system, arguments.manager.lower())
    apt_updated = False

    print(f"Platform: {operating_system} | Manager: {system_manager}\n")

    for slug, entry in toolchains.items():
        family = entry.get("family", "")
        if not select_all and slug not in names and family not in families:
            continue

        probe = entry.get("probe", [])
        probe_binary = probe[0] if probe else ""
        manager, target = pick_recipe(entry, operating_system, system_manager)
        summary = " ".join(target) if isinstance(target, list) else target

        if arguments.list:
            print(f"  {slug:<18} {family:<10} {manager} {summary}".rstrip())
            continue

        if probe_binary and has_command(probe_binary):
            print(f"  INSTALLED {slug:<18} ({probe_binary})")
            continue

        if arguments.check:
            print(f"  MISSING   {slug:<18} {manager} {summary}".rstrip())
            continue

        print(f"  INSTALL   {slug}")
        try:
            if manager == "manual":
                print(f"  MANUAL    {summary}")
            elif manager == "script":
                run_install_script(summary, arguments.dry_run)
            else:
                command = build_command(manager, target, arguments.yes)
                if not command:
                    print(f"  SKIP      unavailable on {system_manager}")
                    continue
                needs_sudo = operating_system == "linux" and manager in ("apt", "dnf", "pacman")
                noninteractive = operating_system == "linux" and manager == "apt" and arguments.yes
                if manager == "apt" and not apt_updated:
                    apt_updated = True
                    run_command(["apt-get", "update"], arguments.dry_run, needs_sudo=needs_sudo, noninteractive=noninteractive)
                run_command(command, arguments.dry_run, needs_sudo=needs_sudo, noninteractive=noninteractive)
        except subprocess.CalledProcessError as error:
            if not arguments.continue_on_error:
                raise
            print(f"  FAILED    {slug} (exit {error.returncode})", file=sys.stderr)

    return 0


if __name__ == "__main__":
    raise SystemExit(main())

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
import gzip
import json
import os
from pathlib import Path
import platform
import re
import shlex
import shutil
import stat
import subprocess
import sys
import tarfile
import tempfile
import urllib.error
import urllib.parse
import urllib.request
import zipfile

if sys.version_info < (3, 11):
    sys.exit("Python 3.11+ is required (uses standard library tomllib).")

import tomllib

CODEWORK_ROOT = Path(__file__).resolve().parent.parent
TOOLCHAINS_PATH = CODEWORK_ROOT / "base" / "toolchains.toml"
TOOLCHAIN_ROOT = Path(os.environ.get("CODEWORK_TOOLCHAIN_ROOT", "/opt/toolchains"))
LOCAL_BIN_DIRECTORY = Path("/usr/local/bin")
HTTP_USER_AGENT = "codework-installer/1.0"

SYSTEM_MANAGERS = {
    "darwin": ["brew"],
    "linux": ["apt", "dnf", "pacman"],
    "windows": ["winget", "scoop", "choco"],
}
LANGUAGE_MANAGERS = ["rustup", "ghcup", "elan"]
ECOSYSTEM_MANAGERS = ["cargo", "npm", "pipx", "pip", "opam", "dotnet"]
MANAGER_BINARIES = {"apt": "apt-get", "pip": "pip3"}

APT_UPDATED = False


def has_command(name: str) -> bool:
    return shutil.which(MANAGER_BINARIES.get(name, name)) is not None


def detect_architecture() -> str:
    machine = platform.machine().lower()
    if machine in ("aarch64", "arm64"):
        return "arm64"
    if machine in ("x86_64", "amd64"):
        return "x64"
    return machine


def detect_manager(operating_system: str, requested: str) -> str:
    if requested != "auto":
        return requested
    for candidate in SYSTEM_MANAGERS.get(operating_system, []):
        if has_command(candidate):
            return candidate
    if has_command("brew"):
        return "brew"
    return "none"


def pick_recipe(
    entry: dict,
    operating_system: str,
    architecture: str,
    system_manager: str,
) -> tuple[str, str | list[str]]:
    if operating_system == "linux":
        if architecture == "arm64" and entry.get("linux_arm64_command"):
            return "command", entry["linux_arm64_command"]
        if architecture == "x64" and entry.get("linux_x64_command"):
            return "command", entry["linux_x64_command"]
        if entry.get("linux_command"):
            return "command", entry["linux_command"]
        if entry.get("linux_installer"):
            return "linux_installer", entry["linux_installer"]

    if operating_system == "windows":
        candidates = (
            [system_manager]
            if system_manager not in ("none", "winget", "scoop", "choco")
            else ["scoop", "choco", "winget"]
        )
        for candidate in candidates:
            if candidate in entry and has_command(candidate):
                return candidate, entry[candidate]
    elif system_manager != "none":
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
            "winget", "install", "--id", package, "--exact", "--source", "winget",
            *(["--silent", "--disable-interactivity", "--accept-package-agreements", "--accept-source-agreements"] if accept_prompts else []),
        ],
        "scoop": ["scoop", "install", *packages],
        "choco": ["choco", "install", *yes_flag, "--no-progress", *packages],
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


def is_root_user() -> bool:
    return getattr(os, "geteuid", lambda: 0)() == 0


def run_command(
    command: list[str],
    dry_run: bool,
    needs_sudo: bool = False,
    noninteractive: bool = False,
    environment: dict[str, str] | None = None,
    working_directory: Path | None = None,
) -> None:
    prefix: list[str] = []
    if needs_sudo and not is_root_user() and has_command("sudo"):
        prefix.append("sudo")
    if noninteractive:
        prefix.extend(["env", "DEBIAN_FRONTEND=noninteractive"])
    full_command = [*prefix, *command]
    print(f"  $ {shlex.join(full_command)}")
    if dry_run:
        return
    resolved = shutil.which(full_command[0]) or full_command[0]
    merged_environment = None
    if environment is not None:
        merged_environment = os.environ.copy()
        merged_environment.update(environment)
    subprocess.run(
        [resolved, *full_command[1:]],
        check=True,
        env=merged_environment,
        cwd=str(working_directory) if working_directory else None,
    )


def ensure_apt_packages(packages: list[str], accept_prompts: bool, dry_run: bool) -> None:
    global APT_UPDATED
    if not has_command("apt-get") or not packages:
        return
    yes_flag = ["-y"] if accept_prompts else []
    if not APT_UPDATED:
        APT_UPDATED = True
        run_command(["apt-get", "update"], dry_run, needs_sudo=True, noninteractive=accept_prompts)
    run_command(
        ["apt-get", "install", *yes_flag, *packages],
        dry_run,
        needs_sudo=True,
        noninteractive=accept_prompts,
    )


def run_install_script(url: str, script_arguments: list[str], dry_run: bool) -> None:
    shell = "bash" if has_command("bash") else "sh"
    curl = ["curl", "--proto", "=https", "--tlsv1.2", "-fsSL", url]
    suffix = f" -s -- {shlex.join(script_arguments)}" if script_arguments else ""
    print(f"  $ {shlex.join(curl)} | {shell}{suffix}")
    if dry_run:
        return
    downloaded = subprocess.run(curl, check=True, capture_output=True)
    shell_command = [shell, "-s", "--", *script_arguments] if script_arguments else [shell]
    subprocess.run(shell_command, input=downloaded.stdout, check=True)


def http_headers(for_github_api: bool = False) -> dict[str, str]:
    headers = {"User-Agent": HTTP_USER_AGENT}
    if for_github_api:
        headers["Accept"] = "application/vnd.github+json"
        token = os.environ.get("GITHUB_TOKEN") or os.environ.get("GH_TOKEN")
        if token:
            headers["Authorization"] = f"Bearer {token}"
    return headers


def fetch_text(url: str, for_github_api: bool = False) -> str:
    request = urllib.request.Request(url, headers=http_headers(for_github_api=for_github_api))
    with urllib.request.urlopen(request, timeout=30) as response:
        return response.read().decode("utf-8", errors="replace")


def download_file(url: str, destination: Path) -> None:
    print(f"  download  {url}")
    request = urllib.request.Request(url, headers=http_headers())
    with urllib.request.urlopen(request, timeout=180) as response, destination.open("wb") as handle:
        shutil.copyfileobj(response, handle)


def extract_expanded_github_assets(repository: str, tag: str) -> list[tuple[str, str]]:
    encoded_tag = urllib.parse.quote(tag, safe="/")
    expanded_html = fetch_text(f"https://github.com/{repository}/releases/expanded_assets/{encoded_tag}")
    assets: list[tuple[str, str]] = []
    seen: set[str] = set()
    for match in re.findall(r'href="([^"]+/releases/download/[^"]+)"', expanded_html):
        if match in seen:
            continue
        seen.add(match)
        name = match.rsplit("/", 1)[-1]
        assets.append((name, f"https://github.com{match}"))
    return assets


def list_github_release_assets(repository: str) -> tuple[str, list[tuple[str, str]]]:
    """Return (tag, [(asset_name, download_url), ...]) with rate-limit-free fallback."""
    api_url = f"https://api.github.com/repos/{repository}/releases/latest"
    try:
        payload = json.loads(fetch_text(api_url, for_github_api=True))
        tag = str(payload.get("tag_name", ""))
        assets = [
            (str(asset["name"]), str(asset["browser_download_url"]))
            for asset in payload.get("assets", [])
            if asset.get("name") and asset.get("browser_download_url")
        ]
        if assets:
            return tag, assets
    except (urllib.error.URLError, TimeoutError, json.JSONDecodeError, KeyError):
        pass

    try:
        latest_request = urllib.request.Request(
            f"https://github.com/{repository}/releases/latest",
            headers=http_headers(),
        )
        with urllib.request.urlopen(latest_request, timeout=30) as response:
            final_url = response.url
        if "/releases/tag/" in final_url:
            tag = urllib.parse.unquote(final_url.split("/releases/tag/", 1)[1].rstrip("/"))
            assets = extract_expanded_github_assets(repository, tag)
            if assets:
                return tag, assets
    except (urllib.error.URLError, TimeoutError):
        pass

    # Fallback for repositories without a release marked "Latest" (for example unisonweb/unison).
    releases_html = fetch_text(f"https://github.com/{repository}/releases")
    raw_tags = re.findall(rf'href="/{re.escape(repository)}/releases/tag/([^"]+)"', releases_html)
    decoded_tags: list[str] = []
    seen_tags: set[str] = set()
    for raw_tag in raw_tags:
        decoded = urllib.parse.unquote(raw_tag)
        if decoded not in seen_tags:
            seen_tags.add(decoded)
            decoded_tags.append(decoded)
    prerelease_markers = ("trunk", "nightly", "canary", "alpha", "beta", "rc")
    preferred_tags = [
        tag for tag in decoded_tags if not any(marker in tag.lower() for marker in prerelease_markers)
    ]
    for candidate_tag in [*preferred_tags, *[tag for tag in decoded_tags if tag not in preferred_tags]]:
        try:
            assets = extract_expanded_github_assets(repository, candidate_tag)
            if assets:
                return candidate_tag, assets
        except (urllib.error.URLError, TimeoutError):
            continue
    raise RuntimeError(f"could not discover GitHub release assets for {repository}")


def select_github_asset(
    repository: str,
    matcher,
    description: str,
) -> tuple[str, str, str]:
    tag, assets = list_github_release_assets(repository)
    for name, url in assets:
        if matcher(name):
            return tag, name, url
    raise RuntimeError(f"no {description} asset found in {repository} release {tag}")


def ensure_toolchain_root(dry_run: bool) -> None:
    if dry_run:
        return
    if TOOLCHAIN_ROOT.exists() and os.access(TOOLCHAIN_ROOT, os.W_OK):
        (TOOLCHAIN_ROOT / "bin").mkdir(parents=True, exist_ok=True)
        return
    run_command(["mkdir", "-p", str(TOOLCHAIN_ROOT), str(TOOLCHAIN_ROOT / "bin")], dry_run=False, needs_sudo=True)
    if not is_root_user() and hasattr(os, "getuid"):
        owner = f"{os.getuid()}:{os.getgid()}"
        run_command(["chown", "-R", owner, str(TOOLCHAIN_ROOT)], dry_run=False, needs_sudo=True)


def make_world_readable(directory: Path, dry_run: bool) -> None:
    if dry_run or not directory.exists():
        return
    needs_sudo = not os.access(directory, os.W_OK)
    run_command(["chmod", "-R", "a+rX,go-w", str(directory)], dry_run=False, needs_sudo=needs_sudo)


def install_symlink(target: Path, link_name: str, dry_run: bool) -> None:
    destination = LOCAL_BIN_DIRECTORY / link_name
    print(f"  link      {destination} -> {target}")
    if dry_run:
        return
    needs_sudo = not os.access(LOCAL_BIN_DIRECTORY, os.W_OK)
    run_command(["ln", "-sfn", str(target), str(destination)], dry_run=False, needs_sudo=needs_sudo)


def install_exec_wrapper(
    target: Path,
    link_name: str,
    dry_run: bool,
    environment: dict[str, str] | None = None,
    default_environment: dict[str, str] | None = None,
    extra_directories: list[Path] | None = None,
    prepend_path: Path | None = None,
) -> None:
    destinations = [LOCAL_BIN_DIRECTORY / link_name]
    if extra_directories:
        for directory in extra_directories:
            destinations.append(directory / link_name)
    for destination in destinations:
        print(f"  wrapper   {destination} -> {target}")
    if dry_run:
        return
    lines = ["#!/bin/sh"]
    if prepend_path is not None:
        lines.append(f'export PATH={shlex.quote(str(prepend_path))}:"$PATH"')
    if environment:
        for key, value in environment.items():
            lines.append(f"export {key}={shlex.quote(value)}")
    if default_environment:
        for key, value in default_environment.items():
            lines.append(f'if [ -z "${{{key}:-}}" ]; then export {key}={shlex.quote(value)}; fi')
    lines.append(f'exec {shlex.quote(str(target))} "$@"')
    script_text = "\n".join(lines) + "\n"
    with tempfile.NamedTemporaryFile("w", delete=False, encoding="utf-8") as handle:
        handle.write(script_text)
        temporary_path = Path(handle.name)
    try:
        os.chmod(temporary_path, 0o755)
        for destination in destinations:
            destination_directory = destination.parent
            needs_sudo = not destination_directory.exists() or not os.access(destination_directory, os.W_OK)
            if not destination_directory.exists():
                run_command(["mkdir", "-p", str(destination_directory)], dry_run=False, needs_sudo=needs_sudo)
            run_command(["install", "-m", "755", str(temporary_path), str(destination)], dry_run=False, needs_sudo=needs_sudo)
    finally:
        if temporary_path.exists():
            temporary_path.unlink()


def install_shell_wrapper(
    script_body: str,
    link_name: str,
    dry_run: bool,
    extra_directories: list[Path] | None = None,
) -> None:
    destinations = [LOCAL_BIN_DIRECTORY / link_name]
    if extra_directories:
        for directory in extra_directories:
            destinations.append(directory / link_name)
    for destination in destinations:
        print(f"  wrapper   {destination}")
    if dry_run:
        return
    script_text = f"#!/bin/sh\n{script_body.rstrip()}\n"
    with tempfile.NamedTemporaryFile("w", delete=False, encoding="utf-8") as handle:
        handle.write(script_text)
        temporary_path = Path(handle.name)
    try:
        os.chmod(temporary_path, 0o755)
        for destination in destinations:
            destination_directory = destination.parent
            needs_sudo = not destination_directory.exists() or not os.access(destination_directory, os.W_OK)
            if not destination_directory.exists():
                run_command(["mkdir", "-p", str(destination_directory)], dry_run=False, needs_sudo=needs_sudo)
            run_command(["install", "-m", "755", str(temporary_path), str(destination)], dry_run=False, needs_sudo=needs_sudo)
    finally:
        if temporary_path.exists():
            temporary_path.unlink()


def find_system_binary(binary_name: str) -> Path | None:
    for standard_directory in (Path("/usr/bin"), Path("/bin")):
        candidate = standard_directory / binary_name
        if candidate.is_file() and os.access(candidate, os.X_OK):
            return candidate
    for raw_entry in os.environ.get("PATH", "").split(os.pathsep):
        if not raw_entry:
            continue
        directory = Path(raw_entry)
        if directory.resolve() == LOCAL_BIN_DIRECTORY.resolve():
            continue
        candidate = directory / binary_name
        if candidate.is_file() and os.access(candidate, os.X_OK):
            return candidate
    return None


def ensure_cargo_binary() -> tuple[str, dict[str, str]]:
    cargo_binary = shutil.which("cargo") or str(Path.home() / ".cargo" / "bin" / "cargo")
    if not Path(cargo_binary).is_file():
        run_install_script(
            "https://sh.rustup.rs",
            ["-y", "--profile", "minimal", "--default-toolchain", "stable"],
            dry_run=False,
        )
        cargo_binary = shutil.which("cargo") or str(Path.home() / ".cargo" / "bin" / "cargo")
    if not Path(cargo_binary).is_file():
        raise RuntimeError("cargo is required for this toolchain installer")
    cargo_environment = {"PATH": f"{Path(cargo_binary).parent}:{os.environ.get('PATH', '')}"}
    return cargo_binary, cargo_environment


def configure_why3_provers() -> Path:
    why3_directory = TOOLCHAIN_ROOT / "why3"
    why3_configuration_path = why3_directory / "why3.conf"
    ensure_toolchain_root(dry_run=False)
    why3_directory.mkdir(parents=True, exist_ok=True)
    system_why3 = find_system_binary("why3")
    if system_why3 is not None:
        try:
            run_command(
                [str(system_why3), "config", "detect", "--config", str(why3_configuration_path)],
                dry_run=False,
            )
        except subprocess.CalledProcessError:
            run_command(
                [str(system_why3), "config", "--detect", "-C", str(why3_configuration_path)],
                dry_run=False,
            )
        make_world_readable(why3_directory, dry_run=False)
        install_exec_wrapper(
            system_why3,
            "why3",
            dry_run=False,
            default_environment={"WHY3CONFIG": str(why3_configuration_path)},
            extra_directories=[TOOLCHAIN_ROOT / "bin"],
        )
        make_world_readable(TOOLCHAIN_ROOT / "bin", dry_run=False)
    return why3_configuration_path


def extract_zip_with_permissions(archive_path: Path, destination: Path) -> None:
    with zipfile.ZipFile(archive_path) as archive:
        for member in archive.infolist():
            extracted_path = Path(archive.extract(member, destination))
            unix_mode = (member.external_attr >> 16) & 0o777
            if unix_mode and extracted_path.exists() and not extracted_path.is_symlink():
                os.chmod(extracted_path, unix_mode)


def extract_archive(archive_path: Path, target_directory: Path) -> None:
    with tempfile.TemporaryDirectory() as stage:
        stage_path = Path(stage)
        lower_name = archive_path.name.lower()
        if lower_name.endswith(".zip"):
            extract_zip_with_permissions(archive_path, stage_path)
        else:
            with tarfile.open(archive_path, "r:*") as archive:
                if sys.version_info >= (3, 12):
                    archive.extractall(stage_path, filter="tar")
                else:
                    archive.extractall(stage_path)

        entries = list(stage_path.iterdir())
        source_root = entries[0] if len(entries) == 1 and entries[0].is_dir() else stage_path
        if target_directory.exists():
            shutil.rmtree(target_directory)
        shutil.copytree(source_root, target_directory, symlinks=True)


def find_executable(root_directory: Path, binary_name: str, preferred_paths: list[str] | None = None) -> Path:
    for relative in preferred_paths or [f"bin/{binary_name}", f"usr/bin/{binary_name}", binary_name]:
        candidate = root_directory / relative
        if candidate.is_file():
            mode = candidate.stat().st_mode
            if not (mode & stat.S_IXUSR):
                os.chmod(candidate, mode | 0o755)
            return candidate
    for candidate in root_directory.rglob(binary_name):
        if candidate.is_file():
            mode = candidate.stat().st_mode
            if not (mode & stat.S_IXUSR):
                os.chmod(candidate, mode | 0o755)
            return candidate
    raise RuntimeError(f"could not locate {binary_name} inside {root_directory}")


def install_archive_toolchain(
    slug: str,
    url: str,
    archive_filename: str,
    binaries: list[tuple[str, str]],
    dry_run: bool,
    use_wrapper: bool = False,
) -> Path:
    target_directory = TOOLCHAIN_ROOT / slug
    if dry_run:
        print(f"  [dry-run] download {url} -> {target_directory}")
        for binary_name, link_name in binaries:
            print(f"  [dry-run] expose {link_name} ({binary_name})")
        return target_directory
    ensure_toolchain_root(dry_run=False)
    with tempfile.TemporaryDirectory() as temporary:
        archive_path = Path(temporary) / archive_filename
        download_file(url, archive_path)
        extract_archive(archive_path, target_directory)
    make_world_readable(target_directory, dry_run=False)
    for binary_name, link_name in binaries:
        executable = find_executable(target_directory, binary_name)
        if use_wrapper:
            install_exec_wrapper(executable, link_name, dry_run=False)
        else:
            install_symlink(executable, link_name, dry_run=False)
    return target_directory


def install_single_binary_toolchain(
    slug: str,
    url: str,
    binary_name: str,
    link_name: str,
    dry_run: bool,
) -> Path:
    target_directory = TOOLCHAIN_ROOT / slug
    binary_directory = target_directory / "bin"
    binary_path = binary_directory / binary_name
    if dry_run:
        print(f"  [dry-run] download {url} -> {binary_path}")
        print(f"  [dry-run] expose {link_name} ({binary_name})")
        return target_directory
    ensure_toolchain_root(dry_run=False)
    binary_directory.mkdir(parents=True, exist_ok=True)
    download_file(url, binary_path)
    os.chmod(binary_path, 0o755)
    make_world_readable(target_directory, dry_run=False)
    install_symlink(binary_path, link_name, dry_run=False)
    return target_directory


def detect_swift_platform_tag() -> tuple[str, str]:
    """Return (swift_release_name, tarball_platform_slug) for the current Linux distro."""
    os_release_path = Path("/etc/os-release")
    fields: dict[str, str] = {}
    if os_release_path.exists():
        for line in os_release_path.read_text(encoding="utf-8", errors="ignore").splitlines():
            if "=" in line:
                key, value = line.split("=", 1)
                fields[key.strip()] = value.strip().strip('"')
    distro_id = fields.get("ID", "").lower()
    version_id = fields.get("VERSION_ID", "")
    if distro_id == "debian":
        major = version_id.split(".")[0]
        if major == "13":
            return "Debian 13", "debian13"
        return "Debian 12", "debian12"
    if distro_id == "ubuntu":
        if version_id.startswith("24.04"):
            return "Ubuntu 24.04", "ubuntu24.04"
        if version_id.startswith("22.04"):
            return "Ubuntu 22.04", "ubuntu22.04"
    return "Debian 13", "debian13"


def run_linux_installer(
    installer: str,
    architecture: str,
    accept_prompts: bool,
    dry_run: bool,
) -> None:
    if architecture not in ("arm64", "x64"):
        raise RuntimeError(f"unsupported Linux architecture for {installer}: {architecture}")

    if installer == "zig":
        if dry_run:
            print(f"  [dry-run] fetch https://ziglang.org/download/index.json ({architecture}) -> {TOOLCHAIN_ROOT / 'zig'}")
            return
        index = json.loads(fetch_text("https://ziglang.org/download/index.json"))
        stable_versions = [version for version in index.keys() if version != "master"]
        latest_version = stable_versions[0] if stable_versions else "master"
        zig_arch = "aarch64-linux" if architecture == "arm64" else "x86_64-linux"
        tarball_url = index[latest_version][zig_arch]["tarball"]
        install_archive_toolchain("zig", tarball_url, tarball_url.rsplit("/", 1)[-1], [("zig", "zig")], dry_run=False)
        return

    if installer == "gleam":
        triple = "aarch64-unknown-linux-musl" if architecture == "arm64" else "x86_64-unknown-linux-musl"
        xdg_cache_directory = TOOLCHAIN_ROOT / "xdg-cache"
        if dry_run:
            print(f"  [dry-run] fetch gleam-lang/gleam latest ({triple}) -> {TOOLCHAIN_ROOT / 'gleam'}")
            print(f"  [dry-run] pre-warm Gleam Hex/gleam_stdlib offline cache -> {xdg_cache_directory / 'gleam'}")
            return
        _, name, url = select_github_asset(
            "gleam-lang/gleam",
            lambda asset: asset.endswith(f"-{triple}.tar.gz"),
            triple,
        )
        install_archive_toolchain("gleam", url, name, [("gleam", "gleam")], dry_run=False)
        # Pre-warm Hex registry and gleam_stdlib packages into $XDG_CACHE_HOME/gleam for offline sandboxes.
        try:
            hello_directory = CODEWORK_ROOT / "base" / "gleam" / "benchmarks" / "01-hello-world"
            if hello_directory.is_dir():
                xdg_cache_directory.mkdir(parents=True, exist_ok=True)
                gleam_binary = shutil.which("gleam") or str(find_executable(TOOLCHAIN_ROOT / "gleam", "gleam"))
                warmup_environment = {"XDG_CACHE_HOME": str(xdg_cache_directory)}
                with tempfile.TemporaryDirectory() as warmup_directory:
                    project_directory = Path(warmup_directory) / "project"
                    shutil.copytree(hello_directory, project_directory, symlinks=True)
                    run_command(
                        [gleam_binary, "deps", "download"],
                        dry_run=False,
                        environment=warmup_environment,
                        working_directory=project_directory,
                    )
                    if has_command("erl"):
                        run_command(
                            [gleam_binary, "build", "--target", "erlang"],
                            dry_run=False,
                            environment=warmup_environment,
                            working_directory=project_directory,
                        )
                    if has_command("node"):
                        run_command(
                            [gleam_binary, "build", "--target", "javascript"],
                            dry_run=False,
                            environment=warmup_environment,
                            working_directory=project_directory,
                        )
                    generated_manifest = project_directory / "manifest.toml"
                    if generated_manifest.is_file():
                        shutil.copy2(generated_manifest, TOOLCHAIN_ROOT / "gleam" / "warmup-manifest.toml")
                    warmup_packages_source = project_directory / "build" / "packages"
                    warmup_packages_target = TOOLCHAIN_ROOT / "gleam" / "warmup-packages"
                    if warmup_packages_source.is_dir():
                        if warmup_packages_target.exists():
                            shutil.rmtree(warmup_packages_target)
                        shutil.copytree(warmup_packages_source, warmup_packages_target, symlinks=True)
                make_world_readable(xdg_cache_directory, dry_run=False)
                make_world_readable(TOOLCHAIN_ROOT / "gleam", dry_run=False)
        except (subprocess.CalledProcessError, OSError, RuntimeError) as error:
            print(f"  WARN      gleam offline cache warmup failed ({error})", file=sys.stderr)
        return

    if installer == "dart":
        dart_arch = "arm64" if architecture == "arm64" else "x64"
        url = f"https://storage.googleapis.com/dart-archive/channels/stable/release/latest/sdk/dartsdk-linux-{dart_arch}-release.zip"
        install_archive_toolchain(
            "dart-sdk",
            url,
            f"dartsdk-linux-{dart_arch}-release.zip",
            [("dart", "dart"), ("dartaotruntime", "dartaotruntime")],
            dry_run=dry_run,
        )
        return

    if installer == "kotlin":
        if dry_run:
            print(f"  [dry-run] fetch JetBrains/kotlin latest kotlin-compiler-*.zip -> {TOOLCHAIN_ROOT / 'kotlinc'}")
            if architecture == "x64":
                print(
                    f"  [dry-run] fetch JetBrains/kotlin latest kotlin-native-prebuilt-linux-x86_64-*.tar.gz -> {TOOLCHAIN_ROOT / 'kotlin-native'}"
                )
            return
        _, name, url = select_github_asset(
            "JetBrains/kotlin",
            lambda asset: asset.startswith("kotlin-compiler-") and asset.endswith(".zip"),
            "kotlin-compiler zip",
        )
        install_archive_toolchain(
            "kotlinc",
            url,
            name,
            [("kotlinc", "kotlinc"), ("kotlin", "kotlin")],
            dry_run=False,
        )
        if architecture == "x64":
            # Upstream JetBrains/kotlin publishes Linux x86_64 Kotlin/Native prebuilts only (no Linux arm64 host).
            try:
                _, native_name, native_url = select_github_asset(
                    "JetBrains/kotlin",
                    lambda asset: (
                        asset.startswith("kotlin-native-prebuilt-linux-x86_64-")
                        and asset.endswith(".tar.gz")
                    ),
                    "kotlin-native linux-x86_64",
                )
                native_directory = TOOLCHAIN_ROOT / "kotlin-native"
                konan_directory = TOOLCHAIN_ROOT / "konan"
                ensure_toolchain_root(dry_run=False)
                with tempfile.TemporaryDirectory() as temporary:
                    archive_path = Path(temporary) / native_name
                    download_file(native_url, archive_path)
                    extract_archive(archive_path, native_directory)
                native_executable = find_executable(native_directory, "kotlinc-native")
                konan_directory.mkdir(parents=True, exist_ok=True)
                with tempfile.TemporaryDirectory() as warmup_directory:
                    warmup_root = Path(warmup_directory)
                    (warmup_root / "Hello.kt").write_text('fun main() { println("ok") }\n', encoding="utf-8")
                    run_command(
                        [
                            str(native_executable),
                            "-opt",
                            str(warmup_root / "Hello.kt"),
                            "-o",
                            str(warmup_root / "hello"),
                        ],
                        dry_run=False,
                        environment={"KONAN_DATA_DIR": str(konan_directory)},
                        working_directory=warmup_root,
                    )
                make_world_readable(native_directory, dry_run=False)
                make_world_readable(konan_directory, dry_run=False)
                install_exec_wrapper(
                    native_executable,
                    "kotlinc-native",
                    dry_run=False,
                    environment={"KONAN_DATA_DIR": str(konan_directory)},
                    extra_directories=[TOOLCHAIN_ROOT / "bin"],
                )
            except (subprocess.CalledProcessError, urllib.error.URLError, RuntimeError, OSError) as error:
                print(f"  WARN      kotlin-native x64 setup failed ({error})", file=sys.stderr)
        return

    if installer == "scala":
        scala_arch = "aarch64" if architecture == "arm64" else "x86_64"
        asset_suffix = f"-{scala_arch}-pc-linux.tar.gz"
        if dry_run:
            print(f"  [dry-run] fetch scala/scala3 latest (scala3-*{asset_suffix}) -> {TOOLCHAIN_ROOT / 'scala3'}")
            return
        tag, asset_name, url = select_github_asset(
            "scala/scala3",
            lambda asset: asset.startswith("scala3-") and asset.endswith(asset_suffix),
            f"scala3 {asset_suffix}",
        )
        ensure_toolchain_root(dry_run=False)
        target_directory = TOOLCHAIN_ROOT / "scala3"
        if target_directory.exists():
            shutil.rmtree(target_directory)
        with tempfile.TemporaryDirectory() as temporary:
            archive_path = Path(temporary) / asset_name
            download_file(url, archive_path)
            extract_archive(archive_path, target_directory)
        runtime_lib_directory = target_directory / "runtime-lib"
        runtime_lib_directory.mkdir(parents=True, exist_ok=True)
        copied_jars = 0
        for jar_path in sorted(target_directory.rglob("*.jar")):
            name = jar_path.name
            if name.endswith(("-sources.jar", "-javadoc.jar")):
                continue
            if name.startswith(("scala3-library_3-", "scala-library-")):
                shutil.copy2(jar_path, runtime_lib_directory / name)
                copied_jars += 1
        if copied_jars == 0:
            raise RuntimeError(f"no Scala runtime library jars found inside {target_directory} ({tag})")
        scalac_binary = target_directory / "bin" / "scalac"
        scala_binary = target_directory / "bin" / "scala"
        if not scalac_binary.is_file():
            raise RuntimeError(f"scalac not found inside {target_directory}/bin ({tag})")
        os.chmod(scalac_binary, 0o755)
        if scala_binary.is_file():
            os.chmod(scala_binary, 0o755)
        make_world_readable(target_directory, dry_run=False)
        install_exec_wrapper(
            scalac_binary,
            "scalac",
            dry_run=False,
            extra_directories=[TOOLCHAIN_ROOT / "bin"],
        )
        if scala_binary.is_file():
            install_exec_wrapper(
                scala_binary,
                "scala",
                dry_run=False,
                extra_directories=[TOOLCHAIN_ROOT / "bin"],
            )
        make_world_readable(TOOLCHAIN_ROOT / "bin", dry_run=False)
        # Smoke-test completely offline scalac + jar + java execution with zero Coursier cache.
        with tempfile.TemporaryDirectory() as warmup_directory:
            warmup_root = Path(warmup_directory)
            classes_directory = warmup_root / "classes"
            classes_directory.mkdir()
            (warmup_root / "Test.scala").write_text(
                'object Test { def main(args: Array[String]): Unit = println("ok") }\n',
                encoding="utf-8",
            )
            run_command(
                [str(LOCAL_BIN_DIRECTORY / "scalac"), "-d", str(classes_directory), str(warmup_root / "Test.scala")],
                dry_run=False,
                working_directory=warmup_root,
            )
            jar_path = warmup_root / "program.jar"
            run_command(
                ["jar", "cf", str(jar_path), "-C", str(classes_directory), "."],
                dry_run=False,
                working_directory=warmup_root,
            )
            run_command(
                ["java", "-cp", f"{jar_path}:{runtime_lib_directory}/*", "Test"],
                dry_run=False,
                working_directory=warmup_root,
            )
        return

    if installer == "groovy":
        if dry_run:
            print(f"  [dry-run] fetch latest Apache Groovy 4.0 binary zip -> {TOOLCHAIN_ROOT / 'groovy'}")
            return
        version = "4.0.33"
        try:
            index_html = fetch_text("https://downloads.apache.org/groovy/")
            versions = sorted(
                set(re.findall(r'href="(4\.0\.\d+)/"', index_html)),
                key=lambda item: [int(part) for part in item.split(".")],
            )
            if versions:
                version = versions[-1]
        except (urllib.error.URLError, TimeoutError):
            pass
        filename = f"apache-groovy-binary-{version}.zip"
        url = f"https://downloads.apache.org/groovy/{version}/distribution/{filename}"
        install_archive_toolchain(
            "groovy",
            url,
            filename,
            [("groovy", "groovy"), ("groovyc", "groovyc")],
            dry_run=False,
        )
        return

    if installer == "clojure":
        prefix_directory = TOOLCHAIN_ROOT / "clojure"
        url = "https://github.com/clojure/brew-install/releases/latest/download/linux-install.sh"
        if dry_run:
            print(f"  [dry-run] install Clojure CLI from {url} -> {prefix_directory}")
            return
        ensure_toolchain_root(dry_run=False)
        with tempfile.TemporaryDirectory() as temporary:
            script_path = Path(temporary) / "linux-install.sh"
            download_file(url, script_path)
            os.chmod(script_path, 0o755)
            run_command(["bash", str(script_path), "--prefix", str(prefix_directory)], dry_run=False)
        make_world_readable(prefix_directory, dry_run=False)
        install_symlink(prefix_directory / "bin" / "clojure", "clojure", dry_run=False)
        install_symlink(prefix_directory / "bin" / "clj", "clj", dry_run=False)
        # Pre-warm default Clojure runtime jars into ~/.m2 for offline execution.
        with tempfile.TemporaryDirectory() as warmup_directory:
            run_command(
                [str(prefix_directory / "bin" / "clojure"), "-e", "(+ 1 1)"],
                dry_run=False,
                environment={"CLJ_CACHE": warmup_directory},
            )
        return

    if installer == "dotnet":
        dotnet_directory = TOOLCHAIN_ROOT / "dotnet"
        nuget_directory = TOOLCHAIN_ROOT / "nuget"
        if dry_run:
            print(f"  [dry-run] install .NET 9.0 SDK via dotnet-install.sh -> {dotnet_directory}")
            return
        ensure_apt_packages(["libicu-dev", "ca-certificates"], accept_prompts, dry_run=False)
        ensure_toolchain_root(dry_run=False)
        with tempfile.TemporaryDirectory() as temporary:
            script_path = Path(temporary) / "dotnet-install.sh"
            download_file("https://dot.net/v1/dotnet-install.sh", script_path)
            os.chmod(script_path, 0o755)
            run_command(
                ["bash", str(script_path), "--channel", "9.0", "--install-dir", str(dotnet_directory)],
                dry_run=False,
            )
            install_location_temporary = Path(temporary) / "install_location"
            install_location_temporary.write_text(f"{dotnet_directory}\n", encoding="utf-8")
            run_command(["mkdir", "-p", "/etc/dotnet"], dry_run=False, needs_sudo=True)
            run_command(["chmod", "755", "/etc/dotnet"], dry_run=False, needs_sudo=True)
            run_command(
                ["install", "-m", "644", str(install_location_temporary), "/etc/dotnet/install_location"],
                dry_run=False,
                needs_sudo=True,
            )
        dotnet_wrapper_environment = {
            "DOTNET_ROOT": str(dotnet_directory),
            "DOTNET_MULTILEVEL_LOOKUP": "0",
            "DOTNET_EnableDiagnostics": "0",
            "COMPlus_EnableDiagnostics": "0",
            "DOTNET_EnableWriteXorExecute": "0",
            "DOTNET_SKIP_FIRST_TIME_EXPERIENCE": "1",
            "DOTNET_CLI_TELEMETRY_OPTOUT": "1",
            "DOTNET_NOLOGO": "1",
            "RestoreIgnoreFailedSources": "true",
        }
        # Disable W^X DoubleMapper (DOTNET_EnableWriteXorExecute=0) so dotnet does not ftruncate a
        # multi-GB sparse file under RLIMIT_FSIZE (ulimit -f 4194304 = 2 GiB) in sandboxed runs,
        # and ensure DOTNET_CLI_HOME / DOTNET_BUNDLE_EXTRACT_BASE_DIR always point to writable scratch.
        dotnet_wrapper_script = "\n".join(
            [
                f"export DOTNET_ROOT={shlex.quote(str(dotnet_directory))}",
                "export DOTNET_MULTILEVEL_LOOKUP=0",
                "export DOTNET_EnableDiagnostics=0",
                "export COMPlus_EnableDiagnostics=0",
                "export DOTNET_EnableWriteXorExecute=0",
                "export DOTNET_SKIP_FIRST_TIME_EXPERIENCE=1",
                "export DOTNET_CLI_TELEMETRY_OPTOUT=1",
                "export DOTNET_NOLOGO=1",
                "export RestoreIgnoreFailedSources=true",
                'if [ -z "${DOTNET_CLI_HOME:-}" ] || [ ! -w "${DOTNET_CLI_HOME}" ]; then',
                '  export DOTNET_CLI_HOME="${TMPDIR:-/tmp}/dotnet-home"',
                '  mkdir -p "$DOTNET_CLI_HOME" 2>/dev/null || true',
                "fi",
                'if [ -z "${DOTNET_BUNDLE_EXTRACT_BASE_DIR:-}" ]; then',
                '  export DOTNET_BUNDLE_EXTRACT_BASE_DIR="${TMPDIR:-/tmp}/dotnet-bundle"',
                '  mkdir -p "$DOTNET_BUNDLE_EXTRACT_BASE_DIR" 2>/dev/null || true',
                "fi",
                f'if [ -z "${{NUGET_PACKAGES:-}}" ]; then export NUGET_PACKAGES={shlex.quote(str(nuget_directory))}; fi',
                f'exec {shlex.quote(str(dotnet_directory / "dotnet"))} "$@"',
            ]
        )
        install_shell_wrapper(
            dotnet_wrapper_script,
            "dotnet",
            dry_run=False,
            extra_directories=[TOOLCHAIN_ROOT / "bin"],
        )
        # Pre-warm C#, F#, and VB.NET targeting packs and FSharp.Core into shared NuGet cache for offline sandboxes.
        nuget_directory.mkdir(parents=True, exist_ok=True)
        offline_msbuild_flags = [
            "-c",
            "Release",
            "-p:UseSharedCompilation=false",
            "-p:NuGetAudit=false",
            "-p:RestoreIgnoreFailedSources=true",
            "--disable-build-servers",
            "--nologo",
            "-v",
            "q",
        ]
        with tempfile.TemporaryDirectory() as warmup_directory:
            warmup_root = Path(warmup_directory)
            dotnet_environment = {
                **dotnet_wrapper_environment,
                "NUGET_PACKAGES": str(nuget_directory),
                "DOTNET_CLI_HOME": str(warmup_root / "home"),
            }
            cs_directory = warmup_root / "cs"
            cs_directory.mkdir()
            (cs_directory / "warmup.csproj").write_text(
                '<Project Sdk="Microsoft.NET.Sdk"><PropertyGroup><OutputType>Exe</OutputType>'
                '<TargetFramework>net9.0</TargetFramework><ImplicitUsings>enable</ImplicitUsings>'
                '<Nullable>enable</Nullable></PropertyGroup></Project>\n',
                encoding="utf-8",
            )
            (cs_directory / "Program.cs").write_text('Console.WriteLine("ok");\n', encoding="utf-8")
            run_command(
                [str(dotnet_directory / "dotnet"), "build", str(cs_directory / "warmup.csproj"), *offline_msbuild_flags],
                dry_run=False,
                environment=dotnet_environment,
            )

            fs_directory = warmup_root / "fs"
            fs_directory.mkdir()
            (fs_directory / "warmup.fsproj").write_text(
                '<Project Sdk="Microsoft.NET.Sdk"><PropertyGroup><OutputType>Exe</OutputType>'
                '<TargetFramework>net9.0</TargetFramework></PropertyGroup>'
                '<ItemGroup><Compile Include="Program.fs" /></ItemGroup></Project>\n',
                encoding="utf-8",
            )
            (fs_directory / "Program.fs").write_text('printfn "ok"\n', encoding="utf-8")
            run_command(
                [str(dotnet_directory / "dotnet"), "build", str(fs_directory / "warmup.fsproj"), *offline_msbuild_flags],
                dry_run=False,
                environment=dotnet_environment,
            )

            vb_directory = warmup_root / "vb"
            vb_directory.mkdir()
            (vb_directory / "warmup.vbproj").write_text(
                '<Project Sdk="Microsoft.NET.Sdk"><PropertyGroup><OutputType>Exe</OutputType>'
                '<TargetFramework>net9.0</TargetFramework><OptionStrict>On</OptionStrict></PropertyGroup></Project>\n',
                encoding="utf-8",
            )
            (vb_directory / "Program.vb").write_text(
                'Module Program\n  Sub Main()\n    Console.WriteLine("ok")\n  End Sub\nEnd Module\n',
                encoding="utf-8",
            )
            run_command(
                [str(dotnet_directory / "dotnet"), "build", str(vb_directory / "warmup.vbproj"), *offline_msbuild_flags],
                dry_run=False,
                environment=dotnet_environment,
            )
        run_command(["chmod", "755", str(TOOLCHAIN_ROOT)], dry_run=False, needs_sudo=not os.access(TOOLCHAIN_ROOT, os.W_OK))
        make_world_readable(dotnet_directory, dry_run=False)
        make_world_readable(nuget_directory, dry_run=False)
        make_world_readable(TOOLCHAIN_ROOT / "bin", dry_run=False)
        os.chmod(dotnet_directory / "dotnet", 0o755)
        with tempfile.TemporaryDirectory() as smoke_home:
            run_command(
                [str(LOCAL_BIN_DIRECTORY / "dotnet"), "--version"],
                dry_run=False,
                environment={"HOME": smoke_home, "DOTNET_ROOT": ""},
            )
        if has_command("runuser"):
            probe = subprocess.run(
                [
                    "sudo",
                    "runuser",
                    "-u",
                    "nobody",
                    "--",
                    "sh",
                    "-c",
                    f"ulimit -f 4194304 && HOME=/tmp TMPDIR=/tmp DOTNET_ROOT= {shlex.quote(str(TOOLCHAIN_ROOT / 'bin' / 'dotnet'))} --version",
                ],
                capture_output=True,
                text=True,
            )
            if probe.returncode != 0:
                print(
                    f"  WARN      unprivileged dotnet --version check exited {probe.returncode}: "
                    f"stdout={probe.stdout.strip()!r} stderr={probe.stderr.strip()!r}",
                    file=sys.stderr,
                )
        return

    if installer == "julia":
        julia_arch = "aarch64" if architecture == "arm64" else "x86_64"
        if dry_run:
            print(f"  [dry-run] fetch official Julia stable archive ({julia_arch}) -> {TOOLCHAIN_ROOT / 'julia'}")
            return
        versions = json.loads(fetch_text("https://julialang-s3.julialang.org/bin/versions.json"))
        stable = [ver for ver, meta in versions.items() if meta.get("stable")]
        stable.sort(key=lambda item: [int(part) for part in item.split(".")])
        latest = stable[-1]
        tarball_url = None
        for file_entry in versions[latest].get("files", []):
            if (
                file_entry.get("os") == "linux"
                and file_entry.get("arch") == julia_arch
                and file_entry.get("kind") == "archive"
            ):
                tarball_url = str(file_entry["url"])
                break
        if not tarball_url:
            raise RuntimeError(f"no official Julia Linux {julia_arch} archive found for {latest}")
        install_archive_toolchain("julia", tarball_url, tarball_url.rsplit("/", 1)[-1], [("julia", "julia")], dry_run=False)
        return

    if installer == "lean":
        suffix = "-linux_aarch64.zip" if architecture == "arm64" else "-linux.zip"
        if dry_run:
            print(f"  [dry-run] fetch leanprover/lean4 latest (*{suffix}) -> {TOOLCHAIN_ROOT / 'lean'}")
            return
        _, name, url = select_github_asset(
            "leanprover/lean4",
            lambda asset: asset.startswith("lean-") and asset.endswith(suffix),
            f"lean4 {suffix}",
        )
        install_archive_toolchain(
            "lean",
            url,
            name,
            [("lean", "lean"), ("leanc", "leanc"), ("lake", "lake")],
            dry_run=False,
        )
        return

    if installer == "nim":
        nim_arch = "arm64" if architecture == "arm64" else "x64"
        if dry_run:
            print(f"  [dry-run] fetch official Nim Linux {nim_arch} tarball -> {TOOLCHAIN_ROOT / 'nim'}")
            return
        url = f"https://nim-lang.org/download/nim-2.4.2-linux_{nim_arch}.tar.xz"
        try:
            html = fetch_text("https://nim-lang.org/install_unix.html")
            matches = re.findall(
                rf'https://nim-lang\.org/download/nim-[0-9.]+-linux_{nim_arch}\.tar\.xz',
                html,
            )
            if matches:
                url = matches[0]
        except (urllib.error.URLError, TimeoutError):
            pass
        install_archive_toolchain(
            "nim",
            url,
            url.rsplit("/", 1)[-1],
            [("nim", "nim"), ("nimble", "nimble")],
            dry_run=False,
        )
        return

    if installer == "mlton":
        pattern = "arm64-linux.ubuntu-24.04-arm_static.tgz" if architecture == "arm64" else "amd64-linux.ubuntu-24.04_static.tgz"
        if dry_run:
            print(f"  [dry-run] fetch MLton/mlton latest (*{pattern}) -> {TOOLCHAIN_ROOT / 'mlton'}")
            return
        _, name, url = select_github_asset(
            "MLton/mlton",
            lambda asset: asset.endswith(pattern),
            pattern,
        )
        install_archive_toolchain("mlton", url, name, [("mlton", "mlton")], dry_run=False, use_wrapper=True)
        return

    if installer == "chezscheme":
        if has_command("apt-get"):
            ensure_apt_packages(["chezscheme"], accept_prompts, dry_run=dry_run)
        elif has_command("dnf"):
            run_command(["dnf", "install", *(["-y"] if accept_prompts else []), "chez-scheme"], dry_run, needs_sudo=True)
        elif has_command("pacman"):
            run_command(["pacman", "-S", *(["--noconfirm"] if accept_prompts else []), "chez-scheme"], dry_run, needs_sudo=True)
        if not dry_run and not has_command("chez"):
            chez_binary = shutil.which("chezscheme") or shutil.which("scheme")
            if chez_binary:
                install_exec_wrapper(Path(chez_binary), "chez", dry_run=False)
        return

    if installer == "haxe":
        if has_command("apt-get"):
            ensure_apt_packages(["haxe", "neko"], accept_prompts, dry_run=dry_run)
        elif has_command("dnf"):
            run_command(["dnf", "install", *(["-y"] if accept_prompts else []), "haxe", "neko"], dry_run, needs_sudo=True)
        elif has_command("pacman"):
            run_command(["pacman", "-S", *(["--noconfirm"] if accept_prompts else []), "haxe", "neko"], dry_run, needs_sudo=True)
        haxelib_directory = TOOLCHAIN_ROOT / "haxelib"
        if dry_run:
            print(f"  [dry-run] configure haxelib at {haxelib_directory} with hxcpp and hxjava")
            return
        ensure_toolchain_root(dry_run=False)
        haxelib_directory.mkdir(parents=True, exist_ok=True)
        haxelib_environment = {"HAXELIB_PATH": str(haxelib_directory)}
        if has_command("haxelib"):
            run_command(["haxelib", "setup", str(haxelib_directory)], dry_run=False, environment=haxelib_environment)
            for library in ("hxcpp", "hxjava"):
                try:
                    run_command(
                        ["haxelib", "install", library, "--always", "--quiet"],
                        dry_run=False,
                        environment=haxelib_environment,
                    )
                except subprocess.CalledProcessError as error:
                    print(f"  WARN      haxelib install {library} failed (exit {error.returncode})", file=sys.stderr)
            make_world_readable(haxelib_directory, dry_run=False)
        return

    if installer == "crystal":
        crystal_arch = "aarch64" if architecture == "arm64" else "x86_64"
        if dry_run:
            print(f"  [dry-run] fetch crystal-lang/crystal latest (linux-{crystal_arch}-bundled) -> {TOOLCHAIN_ROOT / 'crystal'}")
            return
        ensure_apt_packages(["libgc-dev", "libevent-dev", "libpcre2-dev", "pkg-config"], accept_prompts, dry_run=False)
        _, name, url = select_github_asset(
            "crystal-lang/crystal",
            lambda asset: asset.endswith(f"-linux-{crystal_arch}-bundled.tar.gz"),
            f"crystal linux-{crystal_arch}-bundled",
        )
        install_archive_toolchain("crystal", url, name, [("crystal", "crystal")], dry_run=False, use_wrapper=True)
        return

    if installer == "odin":
        odin_arch = "arm64" if architecture == "arm64" else "amd64"
        if dry_run:
            print(f"  [dry-run] fetch odin-lang/Odin latest (linux-{odin_arch}) -> {TOOLCHAIN_ROOT / 'odin'}")
            return
        if not has_command("clang"):
            ensure_apt_packages(["clang"], accept_prompts, dry_run=False)
        _, name, url = select_github_asset(
            "odin-lang/Odin",
            lambda asset: asset.startswith(f"odin-linux-{odin_arch}-") and asset.endswith(".tar.gz"),
            f"odin linux-{odin_arch}",
        )
        install_archive_toolchain("odin", url, name, [("odin", "odin")], dry_run=False)
        return

    if installer == "v":
        asset_name = "v_linux_arm64.zip" if architecture == "arm64" else "v_linux.zip"
        if dry_run:
            print(f"  [dry-run] fetch vlang/v latest ({asset_name}) -> {TOOLCHAIN_ROOT / 'v'}")
            return
        _, name, url = select_github_asset(
            "vlang/v",
            lambda asset: asset == asset_name,
            asset_name,
        )
        install_archive_toolchain("v", url, name, [("v", "v")], dry_run=False)
        return

    if installer == "koka":
        koka_arch = "arm64" if architecture == "arm64" else "x64"
        if dry_run:
            print(f"  [dry-run] fetch koka-lang/koka latest (linux-{koka_arch}) -> {TOOLCHAIN_ROOT / 'koka'}")
            return
        _, name, url = select_github_asset(
            "koka-lang/koka",
            lambda asset: asset.startswith("koka-") and asset.endswith(f"-linux-{koka_arch}.tar.gz"),
            f"koka linux-{koka_arch}",
        )
        install_archive_toolchain("koka", url, name, [("koka", "koka")], dry_run=False, use_wrapper=True)
        return

    if installer == "roc":
        roc_arch = "arm64" if architecture == "arm64" else "x86_64"
        xdg_cache_directory = TOOLCHAIN_ROOT / "xdg-cache"
        if dry_run:
            print(f"  [dry-run] fetch roc-lang/roc latest (linux_{roc_arch}) -> {TOOLCHAIN_ROOT / 'roc'}")
            print(f"  [dry-run] pre-warm Roc basic-cli platform cache -> {xdg_cache_directory / 'roc'}")
            return
        _, name, url = select_github_asset(
            "roc-lang/roc",
            lambda asset: asset.startswith(f"roc-linux_{roc_arch}-") and asset.endswith(".tar.gz"),
            f"roc linux_{roc_arch}",
        )
        install_archive_toolchain("roc", url, name, [("roc", "roc")], dry_run=False)
        # Pre-warm Roc basic-cli platform tarball into $XDG_CACHE_HOME/roc for offline sandboxes.
        try:
            hello_directory = CODEWORK_ROOT / "base" / "roc" / "benchmarks" / "01-hello-world"
            if (hello_directory / "test.roc").is_file():
                xdg_cache_directory.mkdir(parents=True, exist_ok=True)
                roc_binary = shutil.which("roc") or str(find_executable(TOOLCHAIN_ROOT / "roc", "roc"))
                warmup_environment = {"XDG_CACHE_HOME": str(xdg_cache_directory)}
                with tempfile.TemporaryDirectory() as warmup_directory:
                    project_directory = Path(warmup_directory) / "project"
                    shutil.copytree(hello_directory, project_directory, symlinks=True)
                    run_command(
                        [
                            roc_binary,
                            "build",
                            f"--output={project_directory / 'hello'}",
                            str(project_directory / "test.roc"),
                        ],
                        dry_run=False,
                        environment=warmup_environment,
                        working_directory=project_directory,
                    )
                make_world_readable(xdg_cache_directory, dry_run=False)
        except (subprocess.CalledProcessError, OSError, RuntimeError) as error:
            print(f"  WARN      roc offline cache warmup failed ({error})", file=sys.stderr)
        return

    if installer == "janet":
        if dry_run:
            print(f"  [dry-run] install janet-lang/janet latest ({architecture}) -> {TOOLCHAIN_ROOT / 'janet'}")
            return
        tag, assets = list_github_release_assets("janet-lang/janet")
        asset_map = dict(assets)
        if architecture == "x64":
            for name, url in assets:
                if name.endswith("-linux-x64.tar.gz"):
                    install_archive_toolchain("janet", url, name, [("janet", "janet")], dry_run=False)
                    return
        # Official Janet releases ship amalgamated janet.c + janet.h + shell.c (compiles in ~2s on arm64).
        if not all(required in asset_map for required in ("janet.c", "janet.h", "shell.c")):
            raise RuntimeError(f"missing Janet amalgamation assets in release {tag}")
        ensure_toolchain_root(dry_run=False)
        target_directory = TOOLCHAIN_ROOT / "janet" / "bin"
        target_directory.mkdir(parents=True, exist_ok=True)
        binary_path = target_directory / "janet"
        compiler = shutil.which("cc") or shutil.which("gcc") or shutil.which("clang")
        if not compiler:
            ensure_apt_packages(["gcc", "libc6-dev"], accept_prompts, dry_run=False)
            compiler = shutil.which("cc") or shutil.which("gcc") or "cc"
        with tempfile.TemporaryDirectory() as temporary:
            temporary_root = Path(temporary)
            for filename in ("janet.c", "janet.h", "shell.c"):
                download_file(asset_map[filename], temporary_root / filename)
            run_command(
                [
                    compiler,
                    "-std=c99",
                    "-O2",
                    "-pthread",
                    "-I",
                    str(temporary_root),
                    str(temporary_root / "janet.c"),
                    str(temporary_root / "shell.c"),
                    "-lm",
                    "-ldl",
                    "-o",
                    str(binary_path),
                ],
                dry_run=False,
            )
        make_world_readable(TOOLCHAIN_ROOT / "janet", dry_run=False)
        install_symlink(binary_path, "janet", dry_run=False)
        return

    if installer == "pony":
        pony_arch = "arm64" if architecture == "arm64" else "x86-64"
        asset_name = f"ponyc-{pony_arch}-unknown-linux-ubuntu24.04.tar.gz"
        if dry_run:
            print(f"  [dry-run] fetch ponylang/ponyc latest ({asset_name}) -> {TOOLCHAIN_ROOT / 'ponyc'}")
            return
        ensure_apt_packages(["libssl-dev"], accept_prompts, dry_run=False)
        _, name, url = select_github_asset(
            "ponylang/ponyc",
            lambda asset: asset == asset_name,
            asset_name,
        )
        install_archive_toolchain("ponyc", url, name, [("ponyc", "ponyc")], dry_run=False, use_wrapper=True)
        return

    if installer == "unison":
        asset_name = "ucm-linux-arm64.tar.gz" if architecture == "arm64" else "ucm-linux-x64.tar.gz"
        if dry_run:
            print(f"  [dry-run] fetch unisonweb/unison latest ({asset_name}) -> {TOOLCHAIN_ROOT / 'unison'}")
            return
        _, name, url = select_github_asset(
            "unisonweb/unison",
            lambda asset: asset == asset_name,
            asset_name,
        )
        install_archive_toolchain("unison", url, name, [("ucm", "ucm")], dry_run=False)
        return

    if installer == "c3":
        if architecture != "x64":
            print("  SKIP      c3 upstream releases currently publish Linux x64 prebuilt binaries only")
            return
        if dry_run:
            print(f"  [dry-run] fetch c3lang/c3c latest (c3-linux.tar.gz) -> {TOOLCHAIN_ROOT / 'c3'}")
            return
        _, name, url = select_github_asset(
            "c3lang/c3c",
            lambda asset: asset == "c3-linux.tar.gz",
            "c3-linux.tar.gz",
        )
        install_archive_toolchain("c3", url, name, [("c3c", "c3c")], dry_run=False)
        return

    if installer == "bun":
        asset_name = "bun-linux-aarch64.zip" if architecture == "arm64" else "bun-linux-x64.zip"
        if dry_run:
            print(f"  [dry-run] fetch oven-sh/bun latest ({asset_name}) -> {TOOLCHAIN_ROOT / 'bun'}")
            return
        _, name, url = select_github_asset(
            "oven-sh/bun",
            lambda asset: asset == asset_name,
            asset_name,
        )
        install_archive_toolchain("bun", url, name, [("bun", "bun")], dry_run=False)
        return

    if installer == "deno":
        asset_name = "deno-aarch64-unknown-linux-gnu.zip" if architecture == "arm64" else "deno-x86_64-unknown-linux-gnu.zip"
        if dry_run:
            print(f"  [dry-run] fetch denoland/deno latest ({asset_name}) -> {TOOLCHAIN_ROOT / 'deno'}")
            return
        _, name, url = select_github_asset(
            "denoland/deno",
            lambda asset: asset == asset_name,
            asset_name,
        )
        install_archive_toolchain("deno", url, name, [("deno", "deno")], dry_run=False)
        return

    if installer == "swift":
        platform_name, tarball_slug = detect_swift_platform_tag()
        if dry_run:
            print(f"  [dry-run] fetch official Swift release for {platform_name} ({architecture}) -> {TOOLCHAIN_ROOT / 'swift'}")
            return
        ensure_apt_packages(
            [
                "binutils",
                "git",
                "libcurl4-openssl-dev",
                "libedit-dev",
                "libicu-dev",
                "libncurses-dev",
                "libpython3-dev",
                "libsqlite3-dev",
                "libxml2-dev",
                "pkg-config",
                "tzdata",
                "uuid-dev",
                "zlib1g-dev",
            ],
            accept_prompts,
            dry_run=False,
        )
        releases = json.loads(fetch_text("https://www.swift.org/api/v1/install/releases.json"))
        swift_arch = "aarch64" if architecture == "arm64" else "x86_64"
        selected_release = None
        for release in reversed(releases):
            platforms = release.get("platforms", [])
            if any(
                item.get("name") == platform_name and swift_arch in item.get("archs", [])
                for item in platforms
            ):
                selected_release = release
                break
        if not selected_release:
            raise RuntimeError(f"no official Swift release found for {platform_name} ({swift_arch})")
        version = selected_release["name"]
        tag = selected_release["tag"]
        directory_slug = tarball_slug.replace(".", "")
        if architecture == "arm64":
            url = f"https://download.swift.org/swift-{version}-release/{directory_slug}-aarch64/{tag}/{tag}-{tarball_slug}-aarch64.tar.gz"
        else:
            url = f"https://download.swift.org/swift-{version}-release/{directory_slug}/{tag}/{tag}-{tarball_slug}.tar.gz"
        install_archive_toolchain(
            "swift",
            url,
            url.rsplit("/", 1)[-1],
            [("swiftc", "swiftc"), ("swift", "swift")],
            dry_run=False,
        )
        return

    if installer == "gforth":
        prefix_directory = TOOLCHAIN_ROOT / "gforth"
        if dry_run:
            print(f"  [dry-run] install gforth via apt or build from source -> {prefix_directory}")
            return
        if has_command("apt-get"):
            try:
                ensure_apt_packages(["gforth", "libtool-bin", "libffi-dev"], accept_prompts, dry_run=False)
            except subprocess.CalledProcessError:
                pass
        if has_command("gforth"):
            return
        ensure_apt_packages(
            [
                "build-essential",
                "autoconf",
                "automake",
                "autotools-dev",
                "libtool",
                "libtool-bin",
                "libltdl-dev",
                "libffi-dev",
                "m4",
                "xz-utils",
            ],
            accept_prompts,
            dry_run=False,
        )
        ensure_toolchain_root(dry_run=False)
        source_urls = [
            "https://www.complang.tuwien.ac.at/forth/gforth/Snapshots/current/gforth.tar.xz",
            "https://ftp.gnu.org/gnu/gforth/gforth-0.7.3.tar.gz",
        ]
        last_error: Exception | None = None
        for source_url in source_urls:
            try:
                with tempfile.TemporaryDirectory() as temporary:
                    temporary_root = Path(temporary)
                    archive_path = temporary_root / source_url.rsplit("/", 1)[-1]
                    source_directory = temporary_root / "src"
                    download_file(source_url, archive_path)
                    extract_archive(archive_path, source_directory)
                    for config_name in ("config.guess", "config.sub"):
                        system_config = Path("/usr/share/misc") / config_name
                        if system_config.is_file():
                            shutil.copy2(system_config, source_directory / config_name)
                    build_environment = {
                        "CFLAGS": "-O2 -Wno-implicit-function-declaration -Wno-incompatible-pointer-types -Wno-int-conversion",
                        "EMACS": "no",
                    }
                    configure_command = [
                        "./configure",
                        f"--prefix={prefix_directory}",
                        f"--with-lispdir={prefix_directory}/share/emacs/site-lisp",
                    ]
                    if architecture == "arm64":
                        configure_command.append("--build=aarch64-unknown-linux-gnu")
                    run_command(
                        configure_command,
                        dry_run=False,
                        environment=build_environment,
                        working_directory=source_directory,
                    )
                    job_count = str(max(1, os.cpu_count() or 2))
                    try:
                        run_command(
                            ["make", f"-j{job_count}", "gforth", "gforth-fast"],
                            dry_run=False,
                            environment=build_environment,
                            working_directory=source_directory,
                        )
                    except subprocess.CalledProcessError:
                        run_command(
                            ["make", "gforth", "gforth-fast"],
                            dry_run=False,
                            environment=build_environment,
                            working_directory=source_directory,
                        )
                    subprocess.run(
                        [
                            "make",
                            "-k",
                            "install",
                            f"elispdir={prefix_directory}/share/emacs/site-lisp",
                            "EMACS=no",
                        ],
                        cwd=str(source_directory),
                        env={**os.environ, **build_environment},
                        check=False,
                    )
                    if not (prefix_directory / "bin" / "gforth").is_file():
                        raise RuntimeError("gforth binary was not installed into prefix/bin")
                last_error = None
                break
            except (subprocess.CalledProcessError, urllib.error.URLError, OSError) as error:
                last_error = error
        if last_error is not None:
            raise RuntimeError(f"failed to build gforth from source: {last_error}") from last_error
        make_world_readable(prefix_directory, dry_run=False)
        gforth_binary = find_executable(prefix_directory, "gforth")
        install_symlink(gforth_binary, "gforth", dry_run=False)
        fast_candidate = prefix_directory / "bin" / "gforth-fast"
        if fast_candidate.is_file():
            install_symlink(fast_candidate, "gforth-fast", dry_run=False)
        return

    if installer == "polyml":
        prefix_directory = TOOLCHAIN_ROOT / "polyml"
        if dry_run:
            print(f"  [dry-run] install polyml via apt or build polyml/polyml from source -> {prefix_directory}")
            return
        if has_command("apt-get"):
            try:
                ensure_apt_packages(["polyml"], accept_prompts, dry_run=False)
            except subprocess.CalledProcessError:
                pass
        if has_command("polyc"):
            return
        ensure_apt_packages(
            ["build-essential", "g++", "make", "libffi-dev", "libgmp-dev"],
            accept_prompts,
            dry_run=False,
        )
        ensure_toolchain_root(dry_run=False)
        tag = "v5.9.2"
        try:
            tags_payload = json.loads(
                fetch_text("https://api.github.com/repos/polyml/polyml/tags?per_page=10", for_github_api=True)
            )
            for item in tags_payload:
                candidate = str(item.get("name", ""))
                if candidate.startswith("v") and candidate[1:2].isdigit():
                    tag = candidate
                    break
        except (urllib.error.URLError, TimeoutError, json.JSONDecodeError, KeyError):
            pass
        source_url = f"https://github.com/polyml/polyml/archive/refs/tags/{tag}.tar.gz"
        with tempfile.TemporaryDirectory() as temporary:
            temporary_root = Path(temporary)
            archive_path = temporary_root / f"polyml-{tag}.tar.gz"
            source_directory = temporary_root / "src"
            download_file(source_url, archive_path)
            extract_archive(archive_path, source_directory)
            run_command(
                ["./configure", f"--prefix={prefix_directory}", "--with-gmp", "--disable-shared"],
                dry_run=False,
                working_directory=source_directory,
            )
            job_count = str(max(1, os.cpu_count() or 2))
            run_command(["make", f"-j{job_count}"], dry_run=False, working_directory=source_directory)
            run_command(["make", "install"], dry_run=False, working_directory=source_directory)
        make_world_readable(prefix_directory, dry_run=False)
        for binary_name in ("poly", "polyc", "polyimport"):
            candidate = prefix_directory / "bin" / binary_name
            if candidate.is_file():
                install_symlink(candidate, binary_name, dry_run=False)
        return

    if installer == "term":
        term_directory = TOOLCHAIN_ROOT / "term"
        bundler_directory = TOOLCHAIN_ROOT / "term-bundler"
        vendor_directory = TOOLCHAIN_ROOT / "term-cargo-vendor"
        if dry_run:
            print(f"  [dry-run] install Term via https://term.surf/load -> {term_directory}")
            print(f"  [dry-run] pre-warm Term esbuild bundler -> {bundler_directory}")
            print(f"  [dry-run] pre-warm Term Rust crates via cargo vendor -> {vendor_directory}")
            return
        ensure_toolchain_root(dry_run=False)
        home_term_root = Path.home() / ".base" / "@term"
        call_binary = home_term_root / "code" / "call" / "term"
        if not call_binary.exists():
            run_install_script("https://term.surf/load", [], dry_run=False)
        if not home_term_root.is_dir():
            raise RuntimeError(f"Term installer did not populate {home_term_root}")
        if term_directory.exists():
            shutil.rmtree(term_directory)
        shutil.copytree(home_term_root, term_directory, symlinks=True)
        resolved_binary = (term_directory / "code" / "call" / "term").resolve()
        if not resolved_binary.is_file():
            resolved_binary = find_executable(term_directory, "term")
        make_world_readable(term_directory, dry_run=False)
        if (Path.home() / ".base").is_dir():
            make_world_readable(Path.home() / ".base", dry_run=False)
        install_exec_wrapper(
            resolved_binary,
            "term",
            dry_run=False,
            extra_directories=[TOOLCHAIN_ROOT / "bin"],
        )
        make_world_readable(TOOLCHAIN_ROOT / "bin", dry_run=False)
        # Pre-warm TypeScript bundler (esbuild) so sandboxed offline builds never hit npmjs.org.
        hello_source = CODEWORK_ROOT / "base" / "term" / "benchmarks" / "01-hello-world" / "code" / "test.term"
        if hello_source.is_file():
            with tempfile.TemporaryDirectory() as warmup_directory:
                warmup_root = Path(warmup_directory)
                warmup_home = warmup_root / "home"
                warmup_output = warmup_root / "node-out"
                warmup_home.mkdir()
                warmup_output.mkdir()
                run_command(
                    [
                        str(resolved_binary),
                        "build",
                        "--emit",
                        "node",
                        "--compile",
                        "--output",
                        str(warmup_output),
                        str(hello_source),
                    ],
                    dry_run=False,
                    environment={"HOME": str(warmup_home)},
                )
                cached_bundler = warmup_home / ".base" / "@term" / "code" / "bundler"
                if cached_bundler.is_dir():
                    if bundler_directory.exists():
                        shutil.rmtree(bundler_directory)
                    shutil.copytree(cached_bundler, bundler_directory, symlinks=True)
                    make_world_readable(bundler_directory, dry_run=False)
        # Pre-warm Rust Cargo crates (superset from 07-concurrent-tasks: uuid, reqwest, tokio, notify, libc).
        concurrent_source = CODEWORK_ROOT / "base" / "term" / "benchmarks" / "07-concurrent-tasks" / "code" / "test.term"
        cargo_binary = shutil.which("cargo") or str(Path.home() / ".cargo" / "bin" / "cargo")
        if concurrent_source.is_file() and Path(cargo_binary).is_file():
            with tempfile.TemporaryDirectory() as warmup_directory:
                warmup_root = Path(warmup_directory)
                rust_output = warmup_root / "rust-out"
                rust_output.mkdir()
                warmup_path = f"{Path(cargo_binary).parent}:{os.environ.get('PATH', '')}"
                run_command(
                    [
                        str(resolved_binary),
                        "build",
                        "--emit",
                        "rust",
                        "--compile",
                        "--release",
                        "--output",
                        str(rust_output),
                        str(concurrent_source),
                    ],
                    dry_run=False,
                    environment={"PATH": warmup_path},
                )
                cargo_manifest = rust_output / "test-cargo" / "Cargo.toml"
                if cargo_manifest.is_file():
                    if vendor_directory.exists():
                        shutil.rmtree(vendor_directory)
                    run_command(
                        [
                            cargo_binary,
                            "vendor",
                            "--manifest-path",
                            str(cargo_manifest),
                            str(vendor_directory),
                        ],
                        dry_run=False,
                        environment={"PATH": warmup_path},
                    )
                    make_world_readable(vendor_directory, dry_run=False)
        return

    if installer == "ballerina":
        suffix = "-swan-lake-linux-arm.zip" if architecture == "arm64" else "-swan-lake-linux.zip"
        if dry_run:
            print(f"  [dry-run] fetch ballerina-platform/ballerina-distribution latest (*{suffix}) -> {TOOLCHAIN_ROOT / 'ballerina'}")
            return
        _, name, url = select_github_asset(
            "ballerina-platform/ballerina-distribution",
            lambda asset: asset.startswith("ballerina-") and asset.endswith(suffix),
            f"ballerina {suffix}",
        )
        install_archive_toolchain("ballerina", url, name, [("bal", "bal")], dry_run=False, use_wrapper=True)
        return

    if installer == "futhark":
        futhark_arch = "aarch64" if architecture == "arm64" else "x86_64"
        if dry_run:
            print(f"  [dry-run] fetch diku-dk/futhark latest (linux-{futhark_arch}) -> {TOOLCHAIN_ROOT / 'futhark'}")
            return
        _, name, url = select_github_asset(
            "diku-dk/futhark",
            lambda asset: asset.startswith("futhark-") and asset.endswith(f"-linux-{futhark_arch}.tar.xz"),
            f"futhark linux-{futhark_arch}",
        )
        install_archive_toolchain("futhark", url, name, [("futhark", "futhark")], dry_run=False)
        return

    if installer == "godot":
        godot_arch = "arm64" if architecture == "arm64" else "x86_64"
        if dry_run:
            print(f"  [dry-run] fetch godotengine/godot latest (linux.{godot_arch}) -> {TOOLCHAIN_ROOT / 'godot'}")
            return
        _, name, url = select_github_asset(
            "godotengine/godot",
            lambda asset: (
                asset.startswith("Godot_v")
                and "_mono_" not in asset
                and asset.endswith(f"_linux.{godot_arch}.zip")
            ),
            f"godot linux.{godot_arch}",
        )
        target_directory = TOOLCHAIN_ROOT / "godot"
        ensure_toolchain_root(dry_run=False)
        with tempfile.TemporaryDirectory() as temporary:
            archive_path = Path(temporary) / name
            download_file(url, archive_path)
            extract_archive(archive_path, target_directory)
        binary_candidates = [
            path
            for path in target_directory.rglob("Godot_v*")
            if path.is_file() and f"linux.{godot_arch}" in path.name
        ]
        if not binary_candidates:
            raise RuntimeError(f"could not locate Godot executable inside {target_directory}")
        godot_binary = binary_candidates[0]
        os.chmod(godot_binary, 0o755)
        make_world_readable(target_directory, dry_run=False)
        install_symlink(godot_binary, "godot", dry_run=False)
        return

    if installer == "moonbit":
        moon_directory = TOOLCHAIN_ROOT / "moon"
        if dry_run:
            print(f"  [dry-run] install MoonBit via https://cli.moonbitlang.com/install/unix.sh -> {moon_directory}")
            print(f"  [dry-run] pre-warm MoonBit registry and moonbitlang/x + moonbitlang/async cache -> {moon_directory}")
            return
        ensure_toolchain_root(dry_run=False)
        home_moon = Path.home() / ".moon"
        if not (home_moon / "bin" / "moon").is_file():
            run_install_script("https://cli.moonbitlang.com/install/unix.sh", [], dry_run=False)
        if not (home_moon / "bin" / "moon").is_file():
            raise RuntimeError(f"MoonBit installer did not populate {home_moon / 'bin' / 'moon'}")
        if moon_directory.exists():
            shutil.rmtree(moon_directory)
        shutil.copytree(home_moon, moon_directory, symlinks=True)
        # Pre-warm MoonBit registry index and moonbitlang/x + moonbitlang/async packages for offline sandboxes.
        try:
            moon_binary = str(moon_directory / "bin" / "moon")
            warmup_environment = {
                "MOON_HOME": str(moon_directory),
                "PATH": f"{moon_directory / 'bin'}:{os.environ.get('PATH', '')}",
            }
            run_command(
                [moon_binary, "update"],
                dry_run=False,
                environment=warmup_environment,
            )
            concurrent_directory = CODEWORK_ROOT / "base" / "moonbit" / "benchmarks" / "07-concurrent-tasks"
            if concurrent_directory.is_dir():
                with tempfile.TemporaryDirectory() as warmup_directory:
                    project_directory = Path(warmup_directory) / "project"
                    shutil.copytree(concurrent_directory, project_directory, symlinks=True)
                    run_command(
                        [moon_binary, "check"],
                        dry_run=False,
                        environment=warmup_environment,
                        working_directory=project_directory,
                    )
                    run_command(
                        [moon_binary, "build", "--target", "native", "--release"],
                        dry_run=False,
                        environment=warmup_environment,
                        working_directory=project_directory,
                    )
        except (subprocess.CalledProcessError, OSError, RuntimeError) as error:
            print(f"  WARN      moonbit offline cache warmup failed ({error})", file=sys.stderr)
        make_world_readable(moon_directory, dry_run=False)
        install_exec_wrapper(
            moon_directory / "bin" / "moon",
            "moon",
            dry_run=False,
            environment={"MOON_HOME": str(moon_directory)},
            extra_directories=[TOOLCHAIN_ROOT / "bin"],
            prepend_path=moon_directory / "bin",
        )
        make_world_readable(TOOLCHAIN_ROOT / "bin", dry_run=False)
        return

    if installer == "purescript":
        asset_name = "linux-arm64.tar.gz" if architecture == "arm64" else "linux64.tar.gz"
        if dry_run:
            print(f"  [dry-run] fetch purescript/purescript latest ({asset_name}) -> {TOOLCHAIN_ROOT / 'purescript'}")
            return
        _, name, url = select_github_asset(
            "purescript/purescript",
            lambda asset: asset == asset_name,
            asset_name,
        )
        install_archive_toolchain("purescript", url, name, [("purs", "purs")], dry_run=False)
        if has_command("npm") and not has_command("spago"):
            run_command(["npm", "install", "-g", "spago"], dry_run=False, needs_sudo=True)
        return

    if installer == "wasmtime":
        wasmtime_architecture = "aarch64-linux" if architecture == "arm64" else "x86_64-linux"
        if dry_run:
            print(f"  [dry-run] fetch bytecodealliance/wasmtime latest (*-{wasmtime_architecture}.tar.xz) -> {TOOLCHAIN_ROOT / 'wasmtime'}")
            return
        _, name, url = select_github_asset(
            "bytecodealliance/wasmtime",
            lambda asset: (
                asset.startswith("wasmtime-")
                and asset.endswith(f"-{wasmtime_architecture}.tar.xz")
                and "c-api" not in asset
                and "min" not in asset
            ),
            f"wasmtime {wasmtime_architecture}",
        )
        install_archive_toolchain("wasmtime", url, name, [("wasmtime", "wasmtime")], dry_run=False)
        return

    if installer == "grain":
        grain_architecture = "arm64" if architecture == "arm64" else "x64"
        asset_name = f"grain-linux-{grain_architecture}.tar.gz"
        if dry_run:
            print(f"  [dry-run] fetch grain-lang/grain latest ({asset_name}) -> {TOOLCHAIN_ROOT / 'grain'}")
            return
        _, name, url = select_github_asset(
            "grain-lang/grain",
            lambda asset: (
                asset == asset_name
                or (asset.startswith("grain-") and asset.endswith(f"-linux-{grain_architecture}.tar.gz"))
            ),
            asset_name,
        )
        install_archive_toolchain("grain", url, name, [("grain", "grain")], dry_run=False)
        return

    if installer == "uiua":
        if architecture == "x64":
            preferred_asset = "uiua-bin-x86_64-unknown-linux-gnu-no-audio.zip"
            fallback_asset = "uiua-bin-x86_64-unknown-linux-gnu.zip"
            if dry_run:
                print(f"  [dry-run] fetch uiua-lang/uiua latest ({preferred_asset}) -> {TOOLCHAIN_ROOT / 'uiua'}")
                return
            tag, assets = list_github_release_assets("uiua-lang/uiua")
            asset_map = dict(assets)
            if preferred_asset in asset_map:
                selected_name = preferred_asset
                selected_url = asset_map[preferred_asset]
            elif fallback_asset in asset_map:
                selected_name = fallback_asset
                selected_url = asset_map[fallback_asset]
            else:
                raise RuntimeError(f"no uiua Linux x64 archive found in uiua-lang/uiua release {tag}")
            install_archive_toolchain("uiua", selected_url, selected_name, [("uiua", "uiua")], dry_run=False)
            return
        uiua_directory = TOOLCHAIN_ROOT / "uiua"
        if dry_run:
            print(f"  [dry-run] cargo install uiua --no-default-features --root {uiua_directory}")
            return
        ensure_toolchain_root(dry_run=False)
        cargo_binary = shutil.which("cargo") or str(Path.home() / ".cargo" / "bin" / "cargo")
        if not Path(cargo_binary).is_file():
            run_install_script(
                "https://sh.rustup.rs",
                ["-y", "--profile", "minimal", "--default-toolchain", "stable"],
                dry_run=False,
            )
            cargo_binary = shutil.which("cargo") or str(Path.home() / ".cargo" / "bin" / "cargo")
        if not Path(cargo_binary).is_file():
            raise RuntimeError("cargo is required to build uiua on Linux arm64")
        cargo_environment = {"PATH": f"{Path(cargo_binary).parent}:{os.environ.get('PATH', '')}"}
        run_command(
            [cargo_binary, "install", "uiua", "--no-default-features", "--root", str(uiua_directory)],
            dry_run=False,
            environment=cargo_environment,
        )
        make_world_readable(uiua_directory, dry_run=False)
        uiua_binary = find_executable(uiua_directory, "uiua")
        install_symlink(uiua_binary, "uiua", dry_run=False)
        return

    if installer == "bqn":
        bqn_directory = TOOLCHAIN_ROOT / "bqn"
        if dry_run:
            print(f"  [dry-run] clone https://github.com/dzaima/CBQN.git and build BQN -> {bqn_directory}")
            return
        ensure_apt_packages(["build-essential", "git", "libffi-dev"], accept_prompts, dry_run=False)
        ensure_toolchain_root(dry_run=False)
        with tempfile.TemporaryDirectory() as temporary:
            source_directory = Path(temporary) / "CBQN"
            run_command(
                ["git", "clone", "--depth", "1", "https://github.com/dzaima/CBQN.git", str(source_directory)],
                dry_run=False,
            )
            job_count = str(max(1, os.cpu_count() or 2))
            run_command(["make", f"-j{job_count}"], dry_run=False, working_directory=source_directory)
            built_binary = source_directory / "BQN"
            if not built_binary.is_file():
                built_binary = find_executable(source_directory, "BQN")
            binary_directory = bqn_directory / "bin"
            binary_directory.mkdir(parents=True, exist_ok=True)
            destination_binary = binary_directory / "bqn"
            shutil.copy2(built_binary, destination_binary)
            os.chmod(destination_binary, 0o755)
        make_world_readable(bqn_directory, dry_run=False)
        install_symlink(bqn_directory / "bin" / "bqn", "bqn", dry_run=False)
        return

    if installer == "xgo":
        xgo_architecture = "arm64" if architecture == "arm64" else "amd64"
        if dry_run:
            print(f"  [dry-run] fetch goplus/xgo latest (xgo*.linux-{xgo_architecture}.tar.gz) -> {TOOLCHAIN_ROOT / 'xgo'}")
            return
        _, name, url = select_github_asset(
            "goplus/xgo",
            lambda asset: asset.startswith("xgo") and asset.endswith(f".linux-{xgo_architecture}.tar.gz"),
            f"xgo linux-{xgo_architecture}",
        )
        install_archive_toolchain("xgo", url, name, [("xgo", "xgo")], dry_run=False)
        return

    if installer == "basedpl":
        asset_name = "bpl-linux-arm64" if architecture == "arm64" else "bpl-linux-x86_64"
        if dry_run:
            print(f"  [dry-run] fetch AnswerDotAI/basedpl latest ({asset_name}) -> {TOOLCHAIN_ROOT / 'basedpl' / 'bin' / 'bpl'}")
            return
        _, _, url = select_github_asset(
            "AnswerDotAI/basedpl",
            lambda asset: asset == asset_name,
            asset_name,
        )
        install_single_binary_toolchain("basedpl", url, "bpl", "bpl", dry_run=False)
        return

    if installer == "c6":
        if architecture != "x64":
            print("  SKIP      c6 upstream releases currently publish Linux x64 prebuilt binaries only")
            return
        if dry_run:
            print(f"  [dry-run] fetch c6lang/c6 latest (c6-*-x86_64.tar.gz) -> {TOOLCHAIN_ROOT / 'c6'}")
            return
        _, name, url = select_github_asset(
            "c6lang/c6",
            lambda asset: asset.startswith("c6-") and asset.endswith("-x86_64.tar.gz"),
            "c6 x86_64.tar.gz",
        )
        target_directory = TOOLCHAIN_ROOT / "c6"
        ensure_toolchain_root(dry_run=False)
        with tempfile.TemporaryDirectory() as temporary:
            archive_path = Path(temporary) / name
            download_file(url, archive_path)
            extract_archive(archive_path, target_directory)
        make_world_readable(target_directory, dry_run=False)
        executable = find_executable(target_directory, "c6c")
        runtime_path = next(target_directory.rglob("rt.c6"), None)
        wrapper_environment = {"C6C_RT": str(runtime_path)} if runtime_path is not None else None
        install_exec_wrapper(
            executable,
            "c6c",
            dry_run=False,
            environment=wrapper_environment,
            extra_directories=[TOOLCHAIN_ROOT / "bin"],
        )
        make_world_readable(TOOLCHAIN_ROOT / "bin", dry_run=False)
        return

    if installer == "vanta":
        vanta_architecture = "arm64" if architecture == "arm64" else "amd64"
        if dry_run:
            print(f"  [dry-run] fetch vantamaxx/vanta latest (vanta-*-linux-{vanta_architecture}.tar.gz) -> {TOOLCHAIN_ROOT / 'vanta'}")
            return
        _, name, url = select_github_asset(
            "vantamaxx/vanta",
            lambda asset: asset.startswith("vanta-") and asset.endswith(f"-linux-{vanta_architecture}.tar.gz"),
            f"vanta linux-{vanta_architecture}",
        )
        install_archive_toolchain("vanta", url, name, [("vanta", "vanta")], dry_run=False)
        return

    if installer == "xu":
        xu_architecture = "arm64" if architecture == "arm64" else "x64"
        if dry_run:
            print(f"  [dry-run] fetch xulang-org/xu latest (xu-*-linux-{xu_architecture}.tar.gz) -> {TOOLCHAIN_ROOT / 'xu'}")
            return
        _, name, url = select_github_asset(
            "xulang-org/xu",
            lambda asset: asset.startswith("xu-") and asset.endswith(f"-linux-{xu_architecture}.tar.gz"),
            f"xu linux-{xu_architecture}",
        )
        target_directory = TOOLCHAIN_ROOT / "xu"
        ensure_toolchain_root(dry_run=False)
        with tempfile.TemporaryDirectory() as temporary:
            archive_path = Path(temporary) / name
            download_file(url, archive_path)
            extract_archive(archive_path, target_directory)
        make_world_readable(target_directory, dry_run=False)
        executable = find_executable(target_directory, "xu")
        stdlib_root: Path | None = None
        for runtime_directory in target_directory.rglob("runtime"):
            if runtime_directory.is_dir() and (
                (runtime_directory / "core").exists() or (runtime_directory / "core.xu").exists()
            ):
                stdlib_root = runtime_directory.parent
                break
        wrapper_environment = {"XU_STDLIB_ROOT": str(stdlib_root)} if stdlib_root is not None else None
        install_exec_wrapper(
            executable,
            "xu",
            dry_run=False,
            environment=wrapper_environment,
            extra_directories=[TOOLCHAIN_ROOT / "bin"],
        )
        make_world_readable(TOOLCHAIN_ROOT / "bin", dry_run=False)
        return

    if installer == "whim":
        whim_triple = "aarch64-unknown-linux-gnu" if architecture == "arm64" else "x86_64-unknown-linux-gnu"
        if dry_run:
            print(f"  [dry-run] fetch carthage-software/whim latest (whim-*-{whim_triple}.tar.gz) -> {TOOLCHAIN_ROOT / 'whim'}")
            return
        _, name, url = select_github_asset(
            "carthage-software/whim",
            lambda asset: asset.startswith("whim-") and asset.endswith(f"-{whim_triple}.tar.gz"),
            f"whim {whim_triple}",
        )
        install_archive_toolchain("whim", url, name, [("whim", "whim")], dry_run=False)
        return

    if installer == "echolang":
        asset_name = "echo-linux-arm64.tar.gz" if architecture == "arm64" else "echo-linux-x86_64.tar.gz"
        if dry_run:
            print(f"  [dry-run] fetch echolang/echo latest ({asset_name}) -> {TOOLCHAIN_ROOT / 'echolang'} (linked as echoc)")
            return
        _, name, url = select_github_asset(
            "echolang/echo",
            lambda asset: asset == asset_name,
            asset_name,
        )
        target_directory = TOOLCHAIN_ROOT / "echolang"
        ensure_toolchain_root(dry_run=False)
        with tempfile.TemporaryDirectory() as temporary:
            archive_path = Path(temporary) / name
            download_file(url, archive_path)
            extract_archive(archive_path, target_directory)
        make_world_readable(target_directory, dry_run=False)
        # Never shadow POSIX /bin/echo: expose the compiler strictly as /usr/local/bin/echoc.
        try:
            executable = find_executable(target_directory, "echoc")
        except RuntimeError:
            executable = find_executable(target_directory, "echo")
        install_symlink(executable, "echoc", dry_run=False)
        return

    if installer == "ant-lang":
        asset_name = "ant_linux_arm64" if architecture == "arm64" else "ant_linux_amd64"
        if dry_run:
            print(f"  [dry-run] fetch ant-src/ant latest ({asset_name}) -> {TOOLCHAIN_ROOT / 'ant-lang' / 'bin' / 'ant'}")
            return
        _, _, url = select_github_asset(
            "ant-src/ant",
            lambda asset: asset == asset_name,
            asset_name,
        )
        install_single_binary_toolchain("ant-lang", url, "ant", "ant", dry_run=False)
        return

    if installer == "tov":
        if architecture != "x64":
            print("  SKIP      tov upstream releases currently publish Linux x64 prebuilt binaries only")
            return
        if dry_run:
            print(f"  [dry-run] fetch richiemcilroy/Tov latest (tov-linux-x86_64.tar.gz) -> {TOOLCHAIN_ROOT / 'tov'}")
            return
        _, name, url = select_github_asset(
            "richiemcilroy/Tov",
            lambda asset: asset == "tov-linux-x86_64.tar.gz",
            "tov-linux-x86_64.tar.gz",
        )
        install_archive_toolchain("tov", url, name, [("tov", "tov")], dry_run=False)
        return

    if installer == "prism-lang":
        prism_triple = "aarch64-unknown-linux-gnu" if architecture == "arm64" else "x86_64-unknown-linux-gnu"
        if dry_run:
            print(f"  [dry-run] fetch sdiehl/prism latest (prism-*-{prism_triple}.tar.gz) -> {TOOLCHAIN_ROOT / 'prism-lang'}")
            return
        _, name, url = select_github_asset(
            "sdiehl/prism",
            lambda asset: asset.startswith("prism-") and asset.endswith(f"-{prism_triple}.tar.gz"),
            f"prism {prism_triple}",
        )
        install_archive_toolchain("prism-lang", url, name, [("prism", "prism")], dry_run=False)
        return

    if installer == "mojo":
        venv_directory = TOOLCHAIN_ROOT / "mojo"
        if dry_run:
            print(f"  [dry-run] install Modular Mojo Python wheel into {venv_directory}")
            return
        ensure_apt_packages(["python3-venv", "python3-pip"], accept_prompts, dry_run=False)
        ensure_toolchain_root(dry_run=False)
        if venv_directory.exists():
            shutil.rmtree(venv_directory)
        run_command(["python3", "-m", "venv", str(venv_directory)], dry_run=False)
        run_command(
            [str(venv_directory / "bin" / "pip"), "install", "--no-cache-dir", "--upgrade", "pip", "mojo"],
            dry_run=False,
        )
        mojo_binary = find_executable(venv_directory, "mojo")
        make_world_readable(venv_directory, dry_run=False)
        install_exec_wrapper(
            mojo_binary,
            "mojo",
            dry_run=False,
            extra_directories=[TOOLCHAIN_ROOT / "bin"],
            prepend_path=venv_directory / "bin",
        )
        return

    if installer == "dafny":
        dafny_architecture = "arm64" if architecture == "arm64" else "x64"
        if dry_run:
            print(f"  [dry-run] fetch dafny-lang/dafny latest ({dafny_architecture} Linux zip) -> {TOOLCHAIN_ROOT / 'dafny'}")
            return
        tag, assets = list_github_release_assets("dafny-lang/dafny")
        selected = None
        for name, url in assets:
            lower_name = name.lower()
            if (
                lower_name.startswith("dafny-")
                and f"-{dafny_architecture}-" in lower_name
                and ("ubuntu" in lower_name or "linux" in lower_name)
                and lower_name.endswith(".zip")
            ):
                selected = (name, url)
                break
        if selected is None:
            if architecture == "arm64":
                print(f"  SKIP      dafny upstream release {tag} currently publishes Linux x64 prebuilt binaries only")
                return
            raise RuntimeError(f"no dafny Linux {dafny_architecture} zip found in dafny-lang/dafny release {tag}")
        selected_name, selected_url = selected
        target_directory = TOOLCHAIN_ROOT / "dafny"
        ensure_toolchain_root(dry_run=False)
        with tempfile.TemporaryDirectory() as temporary:
            archive_path = Path(temporary) / selected_name
            download_file(selected_url, archive_path)
            extract_archive(archive_path, target_directory)
        dafny_binary = find_executable(target_directory, "dafny")
        for bundled_z3 in target_directory.rglob("z3*"):
            if bundled_z3.is_file() and bundled_z3.parent.name == "bin":
                os.chmod(bundled_z3, bundled_z3.stat().st_mode | 0o755)
        make_world_readable(target_directory, dry_run=False)
        install_shell_wrapper(
            "dafny",
            (
                "#!/bin/sh\n"
                "export DOTNET_ROOT=/opt/toolchains/dotnet\n"
                "export DOTNET_MULTILEVEL_LOOKUP=0\n"
                "export DOTNET_EnableWriteXorExecute=0\n"
                "export DOTNET_EnableDiagnostics=0\n"
                "export COMPlus_EnableDiagnostics=0\n"
                "export DOTNET_SKIP_FIRST_TIME_EXPERIENCE=1\n"
                "export DOTNET_CLI_TELEMETRY_OPTOUT=1\n"
                "export DOTNET_NOLOGO=1\n"
                "export DOTNET_BUNDLE_EXTRACT_BASE_DIR=\"${DOTNET_BUNDLE_EXTRACT_BASE_DIR:-${TMPDIR:-/tmp}/dotnet-bundle}\"\n"
                f"exec {shlex.quote(str(dafny_binary))} \"$@\"\n"
            ),
            dry_run=False,
            extra_directories=[TOOLCHAIN_ROOT / "bin"],
        )
        make_world_readable(TOOLCHAIN_ROOT / "bin", dry_run=False)
        return

    if installer == "alloy":
        alloy_directory = TOOLCHAIN_ROOT / "alloy"
        jar_path = alloy_directory / "alloy.jar"
        if dry_run:
            print(f"  [dry-run] fetch AlloyTools/org.alloytools.alloy latest (org.alloytools.alloy.dist.jar) -> {jar_path}")
            return
        _, _, url = select_github_asset(
            "AlloyTools/org.alloytools.alloy",
            lambda asset: asset == "org.alloytools.alloy.dist.jar",
            "org.alloytools.alloy.dist.jar",
        )
        ensure_toolchain_root(dry_run=False)
        alloy_directory.mkdir(parents=True, exist_ok=True)
        download_file(url, jar_path)
        make_world_readable(alloy_directory, dry_run=False)
        install_shell_wrapper(
            f'exec java -jar {shlex.quote(str(jar_path))} "$@"',
            "alloy",
            dry_run=False,
            extra_directories=[TOOLCHAIN_ROOT / "bin"],
        )
        make_world_readable(TOOLCHAIN_ROOT / "bin", dry_run=False)
        return

    if installer == "tlaplus":
        tlaplus_directory = TOOLCHAIN_ROOT / "tlaplus"
        jar_path = tlaplus_directory / "tla2tools.jar"
        if dry_run:
            print(f"  [dry-run] fetch tlaplus/tlaplus latest (tla2tools.jar) -> {jar_path}")
            return
        _, _, url = select_github_asset(
            "tlaplus/tlaplus",
            lambda asset: asset == "tla2tools.jar",
            "tla2tools.jar",
        )
        ensure_toolchain_root(dry_run=False)
        tlaplus_directory.mkdir(parents=True, exist_ok=True)
        download_file(url, jar_path)
        make_world_readable(tlaplus_directory, dry_run=False)
        install_shell_wrapper(
            f'exec java -XX:+UseParallelGC -cp {shlex.quote(str(jar_path))} tlc2.TLC "$@"',
            "tlc",
            dry_run=False,
            extra_directories=[TOOLCHAIN_ROOT / "bin"],
        )
        make_world_readable(TOOLCHAIN_ROOT / "bin", dry_run=False)
        return

    if installer == "rocq":
        if dry_run:
            print("  [dry-run] install coq via system manager and expose /usr/local/bin/rocq shim when absent")
            return
        if has_command("apt-get"):
            ensure_apt_packages(["coq"], accept_prompts, dry_run=False)
        elif has_command("dnf"):
            run_command(["dnf", "install", *(["-y"] if accept_prompts else []), "coq"], False, needs_sudo=True)
        elif has_command("pacman"):
            run_command(["pacman", "-S", *(["--noconfirm"] if accept_prompts else []), "coq"], False, needs_sudo=True)
        if find_system_binary("rocq") is None:
            coqc_binary = find_system_binary("coqc") or Path(shutil.which("coqc") or "coqc")
            quoted_coqc = shlex.quote(str(coqc_binary))
            install_shell_wrapper(
                f'if [ "${{1:-}}" = "compile" ]; then\n  shift\n  exec {quoted_coqc} "$@"\nfi\nexec {quoted_coqc} "$@"',
                "rocq",
                dry_run=False,
                extra_directories=[TOOLCHAIN_ROOT / "bin"],
            )
            make_world_readable(TOOLCHAIN_ROOT / "bin", dry_run=False)
        return

    if installer == "why3":
        if dry_run:
            print(f"  [dry-run] install why3 and z3, detect provers -> {TOOLCHAIN_ROOT / 'why3' / 'why3.conf'}")
            return
        if has_command("apt-get"):
            ensure_apt_packages(["why3", "z3"], accept_prompts, dry_run=False)
            try:
                ensure_apt_packages(["alt-ergo"], accept_prompts, dry_run=False)
            except subprocess.CalledProcessError:
                pass
        elif has_command("dnf"):
            run_command(["dnf", "install", *(["-y"] if accept_prompts else []), "why3", "z3"], False, needs_sudo=True)
        elif has_command("pacman"):
            run_command(["pacman", "-S", *(["--noconfirm"] if accept_prompts else []), "why3", "z3"], False, needs_sudo=True)
        configure_why3_provers()
        return

    if installer == "acsl":
        if dry_run:
            print(f"  [dry-run] install why3, z3, and frama-c-base, detect provers -> {TOOLCHAIN_ROOT / 'why3' / 'why3.conf'}")
            return
        if has_command("apt-get"):
            ensure_apt_packages(["why3", "z3"], accept_prompts, dry_run=False)
            for optional_package in ("alt-ergo", "frama-c-base", "frama-c"):
                if optional_package.startswith("frama-c") and find_system_binary("frama-c") is not None:
                    continue
                try:
                    ensure_apt_packages([optional_package], accept_prompts, dry_run=False)
                except subprocess.CalledProcessError:
                    pass
        why3_configuration_path = configure_why3_provers()
        system_framac = find_system_binary("frama-c")
        if system_framac is not None:
            install_exec_wrapper(
                system_framac,
                "frama-c",
                dry_run=False,
                default_environment={"WHY3CONFIG": str(why3_configuration_path)},
                extra_directories=[TOOLCHAIN_ROOT / "bin"],
            )
            make_world_readable(TOOLCHAIN_ROOT / "bin", dry_run=False)
        else:
            print("  WARN      frama-c package unavailable in apt on this Linux release (install via opam install frama-c)", file=sys.stderr)
        return

    if installer == "ats":
        if dry_run:
            print("  [dry-run] install ats2-lang via apt and wrap patscc with detected PATSHOME")
            return
        if has_command("apt-get"):
            ensure_apt_packages(["ats2-lang"], accept_prompts, dry_run=False)
        system_patscc = find_system_binary("patscc")
        if system_patscc is not None:
            patshome_candidates = [
                *sorted(Path("/usr/lib").glob("ats2-postiats-*"), reverse=True),
                Path("/usr/lib/ats2-postiats"),
                Path("/usr/share/ats2-postiats"),
            ]
            detected_patshome = next((path for path in patshome_candidates if path.is_dir()), None)
            default_environment = {"PATSHOME": str(detected_patshome)} if detected_patshome is not None else None
            install_exec_wrapper(
                system_patscc,
                "patscc",
                dry_run=False,
                default_environment=default_environment,
                extra_directories=[TOOLCHAIN_ROOT / "bin"],
            )
            make_world_readable(TOOLCHAIN_ROOT / "bin", dry_run=False)
        return

    if installer == "tptp":
        asset_name = "vampire-Linux-ARM64.zip" if architecture == "arm64" else "vampire-Linux-X64.zip"
        if dry_run:
            print(f"  [dry-run] fetch vprover/vampire latest ({asset_name}) -> {TOOLCHAIN_ROOT / 'vampire'}")
            return
        _, name, url = select_github_asset(
            "vprover/vampire",
            lambda asset: asset == asset_name,
            asset_name,
        )
        target_directory = TOOLCHAIN_ROOT / "vampire"
        ensure_toolchain_root(dry_run=False)
        with tempfile.TemporaryDirectory() as temporary:
            archive_path = Path(temporary) / name
            download_file(url, archive_path)
            extract_archive(archive_path, target_directory)
        try:
            vampire_binary = find_executable(target_directory, "vampire")
        except RuntimeError:
            candidates = [
                path
                for path in target_directory.rglob("vampire*")
                if path.is_file() and path.suffix not in (".txt", ".md", ".pdf", ".json", ".zip")
            ]
            if not candidates:
                raise RuntimeError(f"could not locate vampire executable inside {target_directory}")
            vampire_binary = candidates[0]
            os.chmod(vampire_binary, vampire_binary.stat().st_mode | 0o755)
        make_world_readable(target_directory, dry_run=False)
        install_symlink(vampire_binary, "vampire", dry_run=False)
        return

    if installer == "minizinc":
        if architecture == "arm64":
            if dry_run:
                print("  [dry-run] install minizinc and flatzinc via apt (arm64 fallback)")
                return
            ensure_apt_packages(["minizinc", "flatzinc"], accept_prompts, dry_run=False)
            return
        if dry_run:
            print(f"  [dry-run] fetch MiniZinc/MiniZincIDE latest (x86_64-linux-gnu.tgz) -> {TOOLCHAIN_ROOT / 'minizinc'}")
            return
        ensure_apt_packages(["libegl1", "libgl1", "libopengl0"], accept_prompts, dry_run=False)
        _, name, url = select_github_asset(
            "MiniZinc/MiniZincIDE",
            lambda asset: asset.startswith("MiniZincIDE-") and asset.endswith("-x86_64-linux-gnu.tgz"),
            "MiniZincIDE x86_64-linux-gnu.tgz",
        )
        target_directory = TOOLCHAIN_ROOT / "minizinc"
        ensure_toolchain_root(dry_run=False)
        with tempfile.TemporaryDirectory() as temporary:
            archive_path = Path(temporary) / name
            download_file(url, archive_path)
            extract_archive(archive_path, target_directory)
        minizinc_binary = find_executable(target_directory, "minizinc")
        make_world_readable(target_directory, dry_run=False)
        install_exec_wrapper(
            minizinc_binary,
            "minizinc",
            dry_run=False,
            prepend_path=minizinc_binary.parent,
            extra_directories=[TOOLCHAIN_ROOT / "bin"],
        )
        for companion_binary in ("mzn2fzn", "fzn-gecode"):
            candidate = minizinc_binary.parent / companion_binary
            if candidate.is_file():
                install_symlink(candidate, companion_binary, dry_run=False)
        make_world_readable(TOOLCHAIN_ROOT / "bin", dry_run=False)
        return

    if installer == "fstar":
        fstar_architecture = "aarch64" if architecture == "arm64" else "x86_64"
        if dry_run:
            print(f"  [dry-run] fetch FStarLang/FStar latest (Linux-{fstar_architecture}.tar.gz) -> {TOOLCHAIN_ROOT / 'fstar'}")
            return
        _, name, url = select_github_asset(
            "FStarLang/FStar",
            lambda asset: asset.startswith("fstar-") and asset.endswith(f"-Linux-{fstar_architecture}.tar.gz"),
            f"fstar Linux-{fstar_architecture}",
        )
        install_archive_toolchain("fstar", url, name, [("fstar.exe", "fstar.exe")], dry_run=False)
        return

    if installer == "verus":
        verus_architecture = "arm64-linux" if architecture == "arm64" else "x86-linux"
        if dry_run:
            print(f"  [dry-run] fetch verus-lang/verus latest ({verus_architecture}.zip) -> {TOOLCHAIN_ROOT / 'verus'}")
            return
        _, name, url = select_github_asset(
            "verus-lang/verus",
            lambda asset: asset.startswith("verus-") and asset.endswith(f"-{verus_architecture}.zip"),
            f"verus {verus_architecture}",
        )
        target_directory = TOOLCHAIN_ROOT / "verus"
        ensure_toolchain_root(dry_run=False)
        with tempfile.TemporaryDirectory() as temporary:
            archive_path = Path(temporary) / name
            download_file(url, archive_path)
            extract_archive(archive_path, target_directory)
        verus_binary = find_executable(target_directory, "verus")
        for helper_name in ("rust_verify", "z3"):
            for helper_path in target_directory.rglob(helper_name):
                if helper_path.is_file():
                    os.chmod(helper_path, helper_path.stat().st_mode | 0o755)
        make_world_readable(target_directory, dry_run=False)
        install_symlink(verus_binary, "verus", dry_run=False)
        return

    if installer == "nusmv":
        if architecture != "x64":
            print("  SKIP      nusmv upstream releases currently publish Linux x64 prebuilt binaries only")
            return
        url = "https://nusmv.fbk.eu/distrib/2.7.0/NuSMV-2.7.0-linux64.tar.xz"
        if dry_run:
            print(f"  [dry-run] fetch {url} -> {TOOLCHAIN_ROOT / 'nusmv'}")
            return
        install_archive_toolchain(
            "nusmv",
            url,
            "NuSMV-2.7.0-linux64.tar.xz",
            [("NuSMV", "NuSMV")],
            dry_run=False,
        )
        return

    if installer == "idris-2":
        prefix_directory = TOOLCHAIN_ROOT / "idris2"
        if dry_run:
            print(f"  [dry-run] install idris2 via apt or bootstrap idris-lang/Idris2 with Chez Scheme -> {prefix_directory}")
            return
        if has_command("apt-get"):
            try:
                ensure_apt_packages(["idris2"], accept_prompts, dry_run=False)
            except subprocess.CalledProcessError:
                pass
        if has_command("idris2"):
            return
        ensure_apt_packages(["build-essential", "libgmp-dev", "git", "chezscheme"], accept_prompts, dry_run=False)
        ensure_toolchain_root(dry_run=False)
        chez_binary = shutil.which("chez") or shutil.which("chezscheme") or shutil.which("scheme")
        if not chez_binary:
            raise RuntimeError("Chez Scheme (chez or chezscheme) is required to bootstrap Idris 2")
        tag = "v0.8.0"
        try:
            tags_payload = json.loads(
                fetch_text("https://api.github.com/repos/idris-lang/Idris2/tags?per_page=10", for_github_api=True)
            )
            for item in tags_payload:
                candidate = str(item.get("name", ""))
                if candidate.startswith("v") and candidate[1:2].isdigit():
                    tag = candidate
                    break
        except (urllib.error.URLError, TimeoutError, json.JSONDecodeError, KeyError):
            pass
        source_url = f"https://github.com/idris-lang/Idris2/archive/refs/tags/{tag}.tar.gz"
        with tempfile.TemporaryDirectory() as temporary:
            temporary_root = Path(temporary)
            archive_path = temporary_root / f"idris2-{tag}.tar.gz"
            source_directory = temporary_root / "src"
            download_file(source_url, archive_path)
            extract_archive(archive_path, source_directory)
            run_command(
                ["make", "bootstrap", f"SCHEME={chez_binary}", f"PREFIX={prefix_directory}"],
                dry_run=False,
                working_directory=source_directory,
            )
            run_command(
                ["make", "install", f"PREFIX={prefix_directory}"],
                dry_run=False,
                working_directory=source_directory,
            )
        make_world_readable(prefix_directory, dry_run=False)
        idris2_binary = find_executable(prefix_directory, "idris2")
        install_exec_wrapper(
            idris2_binary,
            "idris2",
            dry_run=False,
            default_environment={"IDRIS2_PREFIX": str(prefix_directory)},
            prepend_path=idris2_binary.parent,
            extra_directories=[TOOLCHAIN_ROOT / "bin"],
        )
        make_world_readable(TOOLCHAIN_ROOT / "bin", dry_run=False)
        return

    if installer == "nushell":
        nushell_triple = "aarch64-unknown-linux-gnu" if architecture == "arm64" else "x86_64-unknown-linux-gnu"
        if dry_run:
            print(f"  [dry-run] fetch nushell/nushell latest ({nushell_triple}.tar.gz) -> {TOOLCHAIN_ROOT / 'nushell'}")
            return
        _, name, url = select_github_asset(
            "nushell/nushell",
            lambda asset: asset.startswith("nu-") and asset.endswith(f"-{nushell_triple}.tar.gz"),
            f"nushell {nushell_triple}",
        )
        install_archive_toolchain("nushell", url, name, [("nu", "nu")], dry_run=False)
        return

    if installer == "typst":
        typst_triple = "aarch64-unknown-linux-musl" if architecture == "arm64" else "x86_64-unknown-linux-musl"
        asset_name = f"typst-{typst_triple}.tar.xz"
        if dry_run:
            print(f"  [dry-run] fetch typst/typst latest ({asset_name}) -> {TOOLCHAIN_ROOT / 'typst'}")
            return
        _, name, url = select_github_asset(
            "typst/typst",
            lambda asset: asset == asset_name,
            asset_name,
        )
        install_archive_toolchain("typst", url, name, [("typst", "typst")], dry_run=False)
        return

    if installer == "pkl":
        asset_name = "pkl-linux-aarch64" if architecture == "arm64" else "pkl-linux-amd64"
        if dry_run:
            print(f"  [dry-run] fetch apple/pkl latest ({asset_name}) -> {TOOLCHAIN_ROOT / 'pkl' / 'bin' / 'pkl'}")
            return
        _, _, url = select_github_asset(
            "apple/pkl",
            lambda asset: asset == asset_name,
            asset_name,
        )
        install_single_binary_toolchain("pkl", url, "pkl", "pkl", dry_run=False)
        return

    if installer == "cue":
        cue_architecture = "arm64" if architecture == "arm64" else "amd64"
        if dry_run:
            print(f"  [dry-run] fetch cue-lang/cue latest (linux_{cue_architecture}.tar.gz) -> {TOOLCHAIN_ROOT / 'cue'}")
            return
        _, name, url = select_github_asset(
            "cue-lang/cue",
            lambda asset: asset.startswith("cue_") and asset.endswith(f"_linux_{cue_architecture}.tar.gz"),
            f"cue linux_{cue_architecture}",
        )
        install_archive_toolchain("cue", url, name, [("cue", "cue")], dry_run=False)
        return

    if installer == "dhall":
        dhall_architecture = "aarch64-linux" if architecture == "arm64" else "x86_64-linux"
        if dry_run:
            print(f"  [dry-run] fetch dhall-lang/dhall-haskell latest ({dhall_architecture}.tar.bz2) -> {TOOLCHAIN_ROOT / 'dhall'}")
            return
        tag, assets = list_github_release_assets("dhall-lang/dhall-haskell")
        selected = None
        for name, url in assets:
            if re.match(r"^dhall-\d", name) and name.endswith(f"-{dhall_architecture}.tar.bz2"):
                selected = (name, url)
                break
        if selected is None:
            if has_command("apt-get"):
                ensure_apt_packages(["dhall"], accept_prompts, dry_run=False)
                return
            if architecture == "arm64":
                print(f"  SKIP      dhall upstream release {tag} currently publishes Linux x86_64 tarballs only")
                return
            raise RuntimeError(f"no dhall {dhall_architecture} tarball found in dhall-lang/dhall-haskell release {tag}")
        selected_name, selected_url = selected
        install_archive_toolchain("dhall", selected_url, selected_name, [("dhall", "dhall")], dry_run=False)
        return

    if installer == "nickel":
        candidates = (
            ("nickel-arm64-linux", "nickel-aarch64-linux")
            if architecture == "arm64"
            else ("nickel-x86_64-linux",)
        )
        if dry_run:
            print(f"  [dry-run] fetch tweag/nickel latest ({candidates[0]}) -> {TOOLCHAIN_ROOT / 'nickel' / 'bin' / 'nickel'}")
            return
        tag, assets = list_github_release_assets("tweag/nickel")
        asset_map = dict(assets)
        selected_url = next((asset_map[candidate] for candidate in candidates if candidate in asset_map), None)
        if not selected_url:
            raise RuntimeError(f"no nickel Linux {architecture} binary found in tweag/nickel release {tag}")
        install_single_binary_toolchain("nickel", selected_url, "nickel", "nickel", dry_run=False)
        return

    if installer == "kcl":
        kcl_architecture = "arm64" if architecture == "arm64" else "amd64"
        if dry_run:
            print(f"  [dry-run] fetch kcl-lang/cli latest (linux-{kcl_architecture}.tar.gz) -> {TOOLCHAIN_ROOT / 'kcl'}")
            return
        _, name, url = select_github_asset(
            "kcl-lang/cli",
            lambda asset: (
                asset.startswith("kcl-")
                and asset.endswith(f"-linux-{kcl_architecture}.tar.gz")
                and "musl" not in asset
            ),
            f"kcl linux-{kcl_architecture}",
        )
        install_archive_toolchain("kcl", url, name, [("kcl", "kcl")], dry_run=False)
        return

    if installer == "luau":
        if architecture != "x64":
            print("  SKIP      luau upstream releases currently publish Linux x64 prebuilt binaries only")
            return
        if dry_run:
            print(f"  [dry-run] fetch luau-lang/luau latest (luau-ubuntu.zip) -> {TOOLCHAIN_ROOT / 'luau'}")
            return
        _, name, url = select_github_asset(
            "luau-lang/luau",
            lambda asset: asset == "luau-ubuntu.zip",
            "luau-ubuntu.zip",
        )
        install_archive_toolchain("luau", url, name, [("luau", "luau")], dry_run=False)
        return

    if installer == "zed":
        zed_directory = TOOLCHAIN_ROOT / "zed"
        if dry_run:
            print(f"  [dry-run] cargo install --locked --git https://github.com/ZedPL/zedc --bin zedc --root {zed_directory}")
            return
        ensure_toolchain_root(dry_run=False)
        cargo_binary, cargo_environment = ensure_cargo_binary()
        run_command(
            [
                cargo_binary,
                "install",
                "--locked",
                "--git",
                "https://github.com/ZedPL/zedc",
                "--bin",
                "zedc",
                "--root",
                str(zed_directory),
            ],
            dry_run=False,
            environment=cargo_environment,
        )
        make_world_readable(zed_directory, dry_run=False)
        zed_binary = find_executable(zed_directory, "zedc")
        install_symlink(zed_binary, "zedc", dry_run=False)
        return

    if installer == "bend-1":
        bend_directory = TOOLCHAIN_ROOT / "bend-1"
        if dry_run:
            print(f"  [dry-run] cargo install --locked hvm bend-lang --root {bend_directory}")
            return
        ensure_toolchain_root(dry_run=False)
        cargo_binary, cargo_environment = ensure_cargo_binary()
        run_command(
            [
                cargo_binary,
                "install",
                "--locked",
                "hvm",
                "bend-lang",
                "--root",
                str(bend_directory),
            ],
            dry_run=False,
            environment=cargo_environment,
        )
        make_world_readable(bend_directory, dry_run=False)
        bend_binary = find_executable(bend_directory, "bend")
        install_symlink(bend_binary, "bend", dry_run=False)
        hvm_candidate = bend_directory / "bin" / "hvm"
        if hvm_candidate.is_file():
            install_symlink(hvm_candidate, "hvm", dry_run=False)
        return

    if installer == "apl":
        prefix_directory = TOOLCHAIN_ROOT / "apl"
        if dry_run:
            print(f"  [dry-run] install gnu-apl via apt or build GNU APL from source -> {prefix_directory}")
            return
        if has_command("apt-get"):
            try:
                ensure_apt_packages(["gnu-apl"], accept_prompts, dry_run=False)
            except subprocess.CalledProcessError:
                pass
        if has_command("apl"):
            return
        ensure_apt_packages(
            ["build-essential", "g++", "make", "libncurses-dev", "libsqlite3-dev", "gettext"],
            accept_prompts,
            dry_run=False,
        )
        ensure_toolchain_root(dry_run=False)
        archive_name = "apl-2.0.tar.gz"
        try:
            index_html = fetch_text("https://ftp.gnu.org/gnu/apl/")
            candidates = sorted(
                set(re.findall(r'href="(apl-\d+\.\d+(?:\.\d+)?\.tar\.gz)"', index_html)),
                key=lambda item: [int(part) for part in re.findall(r"\d+", item)],
            )
            if candidates:
                archive_name = candidates[-1]
        except (urllib.error.URLError, TimeoutError):
            pass
        source_url = f"https://ftp.gnu.org/gnu/apl/{archive_name}"
        with tempfile.TemporaryDirectory() as temporary:
            temporary_root = Path(temporary)
            archive_path = temporary_root / archive_name
            source_directory = temporary_root / "src"
            download_file(source_url, archive_path)
            extract_archive(archive_path, source_directory)
            build_environment = {
                "CFLAGS": "-O2 -Wno-error",
                "CXXFLAGS": "-O2 -Wno-error",
            }
            run_command(
                ["./configure", f"--prefix={prefix_directory}"],
                dry_run=False,
                environment=build_environment,
                working_directory=source_directory,
            )
            job_count = str(max(1, os.cpu_count() or 2))
            run_command(
                ["make", f"-j{job_count}"],
                dry_run=False,
                environment=build_environment,
                working_directory=source_directory,
            )
            run_command(
                ["make", "install"],
                dry_run=False,
                environment=build_environment,
                working_directory=source_directory,
            )
        make_world_readable(prefix_directory, dry_run=False)
        apl_binary = prefix_directory / "bin" / "apl"
        if not apl_binary.is_file():
            raise RuntimeError(f"GNU APL binary not found at {apl_binary}")
        install_symlink(apl_binary, "apl", dry_run=False)
        return

    if installer == "smalltalk":
        prefix_directory = TOOLCHAIN_ROOT / "smalltalk"
        if dry_run:
            print(f"  [dry-run] install gnu-smalltalk via apt or build GNU Smalltalk 3.2.5 from source -> {prefix_directory}")
            return
        if has_command("apt-get"):
            try:
                ensure_apt_packages(["gnu-smalltalk"], accept_prompts, dry_run=False)
            except subprocess.CalledProcessError:
                pass
        if has_command("gst"):
            return
        ensure_apt_packages(
            [
                "build-essential",
                "gcc",
                "make",
                "libffi-dev",
                "libltdl-dev",
                "libsigsegv-dev",
                "libgmp-dev",
                "zip",
                "gawk",
                "bison",
                "flex",
            ],
            accept_prompts,
            dry_run=False,
        )
        ensure_toolchain_root(dry_run=False)
        archive_name = "smalltalk-3.2.5.tar.xz"
        source_url = f"https://ftp.gnu.org/gnu/smalltalk/{archive_name}"
        with tempfile.TemporaryDirectory() as temporary:
            temporary_root = Path(temporary)
            archive_path = temporary_root / archive_name
            source_directory = temporary_root / "src"
            download_file(source_url, archive_path)
            extract_archive(archive_path, source_directory)
            build_environment = {
                "CFLAGS": (
                    "-O2 -std=gnu11 -Wno-error "
                    "-Wno-implicit-function-declaration "
                    "-Wno-incompatible-pointer-types "
                    "-Wno-int-conversion"
                ),
            }
            run_command(
                [
                    "./configure",
                    f"--prefix={prefix_directory}",
                    "--disable-gtk",
                    "--without-tcl",
                    "--without-tk",
                    "--without-x",
                    "--disable-generational-gc",
                ],
                dry_run=False,
                environment=build_environment,
                working_directory=source_directory,
            )
            job_count = str(max(1, os.cpu_count() or 2))
            run_command(
                ["make", f"-j{job_count}"],
                dry_run=False,
                environment=build_environment,
                working_directory=source_directory,
            )
            run_command(
                ["make", "install"],
                dry_run=False,
                environment=build_environment,
                working_directory=source_directory,
            )
        make_world_readable(prefix_directory, dry_run=False)
        gst_binary = prefix_directory / "bin" / "gst"
        if not gst_binary.is_file():
            raise RuntimeError(f"GNU Smalltalk binary not found at {gst_binary}")
        install_symlink(gst_binary, "gst", dry_run=False)
        return

    installers_json = CODEWORK_ROOT / "base" / "linux-installers.json"
    if installers_json.is_file():
        recipes = json.loads(installers_json.read_text(encoding="utf-8"))
        if installer in recipes:
            if not getattr(run_linux_installer, "_wave_prereqs_installed", False):
                ensure_apt_packages(
                    [
                        "build-essential",
                        "git",
                        "rustc",
                        "cargo",
                        "clang",
                        "lld",
                        "cmake",
                        "pkg-config",
                        "libssl-dev",
                        "python3-pip",
                        "python-is-python3",
                        "unzip",
                        "xz-utils",
                        "zstd",
                    ],
                    accept_prompts=accept_prompts,
                    dry_run=dry_run,
                )
                run_command(
                    [
                        "bash",
                        "-lc",
                        'sudo mkdir -p /usr/local/bin /usr/local/share /opt/toolchains && sudo chown "$(id -u):$(id -g)" /usr/local/bin /usr/local/share /opt/toolchains',
                    ],
                    dry_run=dry_run,
                )
                setattr(run_linux_installer, "_wave_prereqs_installed", True)
            run_command(["bash", "-lc", str(recipes[installer])], dry_run=dry_run)
            if not dry_run:
                for candidate_target in (
                    TOOLCHAIN_ROOT / installer / "target",
                    TOOLCHAIN_ROOT / installer / "compiler" / "target",
                    TOOLCHAIN_ROOT / f"{installer}-src" / "target",
                ):
                    if candidate_target.is_dir():
                        shutil.rmtree(candidate_target, ignore_errors=True)
            return

    raise RuntimeError(f"unknown linux_installer recipe: {installer}")


def expand_selected_slugs(
    toolchains: dict,
    names: set[str],
    families: set[str],
    select_all: bool,
) -> list[str]:
    """Return requested slugs with companions ordered before their dependents."""
    initial = [
        slug
        for slug, entry in toolchains.items()
        if select_all or slug in names or entry.get("family", "") in families
    ]
    ordered: list[str] = []
    visited: set[str] = set()

    def visit(slug: str) -> None:
        if slug in visited or slug not in toolchains:
            return
        visited.add(slug)
        for companion in toolchains[slug].get("companions", []):
            visit(companion)
        ordered.append(slug)

    for slug in initial:
        visit(slug)
    return ordered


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
    global APT_UPDATED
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
    architecture = detect_architecture()
    system_manager = detect_manager(operating_system, arguments.manager.lower())

    print(f"Platform: {operating_system} ({architecture}) | Manager: {system_manager}\n")

    selected_slugs = (
        [
            slug
            for slug, entry in toolchains.items()
            if select_all or slug in names or entry.get("family", "") in families
        ]
        if arguments.list
        else expand_selected_slugs(toolchains, names, families, select_all)
    )

    for slug in selected_slugs:
        entry = toolchains[slug]
        family = entry.get("family", "")
        probe = entry.get("probe", [])
        probe_binary = probe[0] if probe else ""
        manager, target = pick_recipe(entry, operating_system, architecture, system_manager)
        summary = " ".join(target) if isinstance(target, list) else target

        if arguments.list:
            print(f"  {slug:<18} {family:<10} {manager} {summary}".rstrip())
            continue

        if probe_binary and has_command(probe_binary) and not (
            operating_system == "linux" and slug == "objective-c" and not has_command("gnustep-config")
        ):
            print(f"  INSTALLED {slug:<18} ({probe_binary})")
            continue

        if arguments.check:
            print(f"  MISSING   {slug:<18} {manager} {summary}".rstrip())
            continue

        print(f"  INSTALL   {slug}")
        try:
            if manager == "manual":
                print(f"  MANUAL    {summary}")
            elif manager == "linux_installer":
                run_linux_installer(summary, architecture, arguments.yes, arguments.dry_run)
            elif manager == "script":
                script_arguments = entry.get("unix_script_arguments", [])
                run_install_script(summary, script_arguments, arguments.dry_run)
            else:
                if operating_system == "windows" and manager in ("scoop", "choco", "winget"):
                    win_candidates = [
                        (cand, entry[cand])
                        for cand in ("scoop", "choco", "winget")
                        if cand in entry and has_command(cand)
                    ]
                    last_error: Exception | None = None
                    succeeded = False
                    for cand_manager, cand_target in win_candidates:
                        command = build_command(cand_manager, cand_target, arguments.yes)
                        if not command:
                            continue
                        try:
                            run_command(command, arguments.dry_run)
                            succeeded = True
                            break
                        except subprocess.CalledProcessError as err:
                            # winget 0x8A15002B (2316632107): already installed / no applicable update.
                            if cand_manager == "winget" and err.returncode in (2316632107, -1978335189):
                                succeeded = True
                                break
                            last_error = err
                            print(f"  RETRY     {slug}: {cand_manager} exited {err.returncode}, trying fallback...")
                    if not succeeded and last_error is not None:
                        raise last_error
                else:
                    command = build_command(manager, target, arguments.yes)
                    if not command:
                        print(f"  SKIP      unavailable on {system_manager}")
                        continue
                    needs_sudo = operating_system == "linux" and manager in ("apt", "dnf", "pacman", "npm")
                    noninteractive = operating_system == "linux" and manager == "apt" and arguments.yes
                    if manager == "apt" and not APT_UPDATED:
                        APT_UPDATED = True
                        run_command(["apt-get", "update"], arguments.dry_run, needs_sudo=needs_sudo, noninteractive=noninteractive)
                    run_command(command, arguments.dry_run, needs_sudo=needs_sudo, noninteractive=noninteractive)
        except (subprocess.CalledProcessError, urllib.error.URLError, RuntimeError, OSError) as error:
            if not arguments.continue_on_error:
                raise
            print(f"  FAILED    {slug} ({error})", file=sys.stderr)

    return 0


if __name__ == "__main__":
    raise SystemExit(main())

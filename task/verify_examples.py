#!/usr/bin/env python3
"""
Sandboxed code.surf example verifier for `codework`.

Reads an exported manifest of code snippets (`tmp/code-examples-manifest.json`),
compiles and executes snippets for installed languages inside a strict zero-network
OS sandbox (`bwrap` namespaces on Linux, deny-default Seatbelt `sandbox-exec` on
macOS, scrubbed environment, per-snippet ephemeral scratch directory, process-group
SIGKILL timeout, and RLIMIT_FSIZE/RLIMIT_CORE caps), and emits a structured JSON
verification report.
"""

from __future__ import annotations

import argparse
import json
import os
import platform
import resource
import shutil
import signal
import subprocess
import sys
import tempfile
import uuid
from dataclasses import dataclass
from pathlib import Path
from typing import Any


@dataclass(frozen=True)
class LanguageRecipe:
    extension: str
    probe_binary: str
    compile_command: tuple[str, ...]
    run_command: tuple[str, ...]
    declaration_check_command: tuple[str, ...] = ()
    compile_only: bool = False


RECIPES: dict[str, LanguageRecipe] = {
    "c": LanguageRecipe(".c", "cc", ("cc", "-O2", "-std=c11", "{source}", "-o", "{artifact}", "-lm"), ("{artifact}",), ("cc", "-fsyntax-only", "-std=c11", "{source}")),
    "cpp": LanguageRecipe(".cpp", "c++", ("c++", "-O2", "-std=c++20", "{source}", "-o", "{artifact}"), ("{artifact}",), ("c++", "-fsyntax-only", "-std=c++20", "{source}")),
    "rust": LanguageRecipe(".rs", "rustc", ("rustc", "-O", "{source}", "-o", "{artifact}"), ("{artifact}",), ("rustc", "--crate-type", "lib", "--emit=metadata", "{source}", "-o", "{workdir}/lib.rmeta")),
    "go": LanguageRecipe(".go", "go", ("go", "build", "-o", "{artifact}", "{source}"), ("{artifact}",)),
    "zig": LanguageRecipe(".zig", "zig", ("zig", "build-exe", "-O", "ReleaseSafe", "{source}", "-femit-bin={artifact}"), ("{artifact}",), ("zig", "ast-check", "{source}")),
    "python": LanguageRecipe(".py", "python3", (), ("python3", "{source}"), ("python3", "-m", "py_compile", "{source}")),
    "javascript": LanguageRecipe(".mjs", "node", (), ("node", "{source}"), ("node", "--check", "{source}")),
    "typescript": LanguageRecipe(".ts", "node", (), ("node", "--experimental-strip-types", "{source}")),
    "ruby": LanguageRecipe(".rb", "ruby", (), ("ruby", "{source}"), ("ruby", "-c", "{source}")),
    "php": LanguageRecipe(".php", "php", (), ("php", "{source}"), ("php", "-l", "{source}")),
    "perl": LanguageRecipe(".pl", "perl", (), ("perl", "{source}"), ("perl", "-c", "{source}")),
    "lua": LanguageRecipe(".lua", "lua", (), ("lua", "{source}"), ("luac", "-p", "{source}")),
    "r": LanguageRecipe(".R", "Rscript", (), ("Rscript", "{source}")),
    "julia": LanguageRecipe(".jl", "julia", (), ("julia", "{source}")),
    "elixir": LanguageRecipe(".exs", "elixir", (), ("elixir", "{source}")),
    "haskell": LanguageRecipe(".hs", "ghc", ("ghc", "-O2", "{source}", "-o", "{artifact}"), ("{artifact}",)),
    "ocaml": LanguageRecipe(".ml", "ocamlopt", ("ocamlopt", "{source}", "-o", "{artifact}"), ("{artifact}",)),
    "swift": LanguageRecipe(".swift", "swiftc", ("swiftc", "{source}", "-o", "{artifact}"), ("{artifact}",), ("swiftc", "-parse", "{source}")),
    "kotlin": LanguageRecipe(".kt", "kotlinc", ("kotlinc", "{source}", "-include-runtime", "-d", "{artifact}.jar"), ("java", "-jar", "{artifact}.jar")),
    "java": LanguageRecipe(".java", "javac", ("javac", "-d", "{workdir}", "{source}"), ("java", "-cp", "{workdir}", "Main"), compile_only=True),
    "dart": LanguageRecipe(".dart", "dart", (), ("dart", "run", "{source}")),
    "nim": LanguageRecipe(".nim", "nim", ("nim", "c", "-d:release", "--out:{artifact}", "{source}"), ("{artifact}",)),
    "crystal": LanguageRecipe(".cr", "crystal", ("crystal", "build", "{source}", "-o", "{artifact}"), ("{artifact}",)),
    "d": LanguageRecipe(".d", "ldc2", ("ldc2", "{source}", "-of={artifact}"), ("{artifact}",)),
    "v": LanguageRecipe(".v", "v", ("v", "-o", "{artifact}", "{source}"), ("{artifact}",)),
    "odin": LanguageRecipe(".odin", "odin", ("odin", "build", "{workdir}", "-out:{artifact}"), ("{artifact}",)),
    "fortran": LanguageRecipe(".f90", "gfortran", ("gfortran", "-O2", "{source}", "-o", "{artifact}"), ("{artifact}",), ("gfortran", "-fsyntax-only", "{source}")),
    "racket": LanguageRecipe(".rkt", "racket", (), ("racket", "{source}")),
    "scheme": LanguageRecipe(".scm", "guile", (), ("guile", "--no-auto-compile", "{source}")),
    "common-lisp": LanguageRecipe(".lisp", "sbcl", (), ("sbcl", "--script", "{source}")),
    "janet": LanguageRecipe(".janet", "janet", (), ("janet", "{source}")),
    "bash": LanguageRecipe(".sh", "bash", ("bash", "-n", "{source}"), (), compile_only=True),
    "shell": LanguageRecipe(".sh", "sh", ("sh", "-n", "{source}"), (), compile_only=True),
    "term": LanguageRecipe(".term", "term", ("term", "build", "{source}"), (), compile_only=True),
}

ALLOWED_ENV_KEYS = (
    "PATH",
    "RUSTUP_HOME",
    "CARGO_HOME",
    "GOPATH",
    "GOCACHE",
    "DOTNET_ROOT",
    "DOTNET_CLI_HOME",
    "NUGET_PACKAGES",
    "JAVA_HOME",
    "BUN_INSTALL",
    "DENO_INSTALL",
    "ELAN_HOME",
    "SDKROOT",
    "DEVELOPER_DIR",
    "LD_LIBRARY_PATH",
)


def scrubbed_environment(scratch_directory: Path) -> dict[str, str]:
    environment: dict[str, str] = {
        "HOME": str(scratch_directory),
        "TMPDIR": str(scratch_directory),
        "TEMP": str(scratch_directory),
        "TMP": str(scratch_directory),
        "XDG_CACHE_HOME": str(scratch_directory / "cache"),
        "TZ": "UTC",
        "LC_ALL": "C.UTF-8",
        "LANG": "C.UTF-8",
        "USER": "sandbox",
        "LOGNAME": "sandbox",
        "PYTHONDONTWRITEBYTECODE": "1",
        "PYTHONNOUSERSITE": "1",
    }
    for key in ALLOWED_ENV_KEYS:
        value = os.environ.get(key)
        if value:
            environment[key] = value
    environment.setdefault("PATH", "/usr/local/bin:/usr/bin:/bin")
    (scratch_directory / "cache").mkdir(parents=True, exist_ok=True)
    return environment


def apply_child_limits() -> None:
    os.setsid()
    resource.setrlimit(resource.RLIMIT_CORE, (0, 0))
    resource.setrlimit(resource.RLIMIT_FSIZE, (64 * 1024 * 1024, 64 * 1024 * 1024))
    resource.setrlimit(resource.RLIMIT_CPU, (20, 20))


def wrap_sandbox_command(
    command: list[str],
    workdir: Path,
    sandbox_mode: str,
) -> tuple[list[str], Path | None]:
    if sandbox_mode == "off":
        return command, None

    system = platform.system()
    if system == "Linux":
        bwrap = shutil.which("bwrap")
        if not bwrap:
            raise RuntimeError("strict Linux sandbox requires bubblewrap (`bwrap`)")
        wrapped = [
            bwrap,
            "--unshare-all",
            "--unshare-net",
            "--die-with-parent",
            "--new-session",
            "--proc",
            "/proc",
            "--dev",
            "/dev",
            "--tmpfs",
            "/tmp",
        ]
        for ro_directory in (
            "/usr",
            "/lib",
            "/lib64",
            "/bin",
            "/sbin",
            "/etc",
            "/opt/toolchains",
            "/home/admin/.cargo",
            "/home/admin/.rustup",
            "/home/admin/.base",
            "/home/admin/.elan",
            "/home/admin/.bun",
            "/home/admin/.deno",
            "/home/admin/.dotnet",
            "/home/admin/.local",
        ):
            if os.path.exists(ro_directory):
                wrapped.extend(["--ro-bind", ro_directory, ro_directory])
        resolved_workdir = str(workdir.resolve())
        wrapped.extend(["--bind", resolved_workdir, resolved_workdir])
        wrapped.extend(["--chdir", resolved_workdir, "--"])
        wrapped.extend(command)
        return wrapped, None

    if system == "Darwin":
        resolved_workdir = str(workdir.resolve())
        real_home = os.environ.get("HOME", "")
        profile_lines = [
            "(version 1)",
            "(deny default)",
            '(import "system.sb")',
            "(allow process-exec process-fork signal sysctl-read)",
            "(allow process-info* (target self))",
            "(allow file-read-metadata)",
            "(allow mach-lookup)",
            f'(allow file-read* file-map-executable (literal "/") (literal "/private") (literal "/tmp") (literal "/private/tmp") (subpath "/usr") (subpath "/System") (subpath "/Library") (subpath "/bin") (subpath "/sbin") (subpath "/opt/homebrew") (subpath "/Applications/Xcode.app") (subpath "/private/var/db") (subpath "/private/etc") (subpath "/dev") (subpath "{resolved_workdir}"))',
            f'(allow file-write* (literal "/dev/null") (literal "/dev/zero") (subpath "{resolved_workdir}"))',
            '(deny file-read* file-write* (subpath "/Volumes"))',
            "(deny network*)",
        ]
        if real_home:
            for suffix in (".ssh", ".aws", ".gnupg", ".config", "Library/Keychains", "Desktop", "Documents", "Downloads"):
                profile_lines.append(f'(deny file-read* file-write* (subpath "{real_home}/{suffix}"))')
        profile_path = workdir / f"seatbelt-{uuid.uuid4().hex}.sb"
        profile_path.write_text("\n".join(profile_lines) + "\n", encoding="utf-8")
        return ["/usr/bin/sandbox-exec", "-f", str(profile_path), *command], profile_path

    return command, None


def run_sandboxed(
    command: list[str],
    workdir: Path,
    sandbox_mode: str,
    timeout_seconds: float,
) -> tuple[int, str, str, bool]:
    wrapped, profile_path = wrap_sandbox_command(command, workdir, sandbox_mode)
    environment = scrubbed_environment(workdir)
    process = subprocess.Popen(
        wrapped,
        cwd=str(workdir),
        env=environment,
        stdin=subprocess.DEVNULL,
        stdout=subprocess.PIPE,
        stderr=subprocess.PIPE,
        preexec_fn=apply_child_limits,
    )
    timed_out = False
    try:
        stdout_bytes, stderr_bytes = process.communicate(timeout=timeout_seconds)
    except subprocess.TimeoutExpired:
        timed_out = True
        try:
            os.killpg(process.pid, signal.SIGKILL)
        except ProcessLookupError:
            pass
        stdout_bytes, stderr_bytes = process.communicate()
    finally:
        try:
            os.killpg(process.pid, signal.SIGKILL)
        except ProcessLookupError:
            pass
        if profile_path and profile_path.exists():
            try:
                profile_path.unlink()
            except OSError:
                pass

    stdout_text = stdout_bytes[:65_536].decode("utf-8", errors="replace")
    stderr_text = stderr_bytes[:65_536].decode("utf-8", errors="replace")
    return process.returncode or 0, stdout_text, stderr_text, timed_out


def verify_snippet(
    entry: dict[str, Any],
    recipe: LanguageRecipe,
    sandbox_mode: str,
    timeout_seconds: float,
) -> dict[str, Any]:
    snippet_code = str(entry.get("code", ""))
    display_mode = str(entry.get("displayMode") or "runnable")
    source_kind = str(entry.get("source") or entry.get("kind") or "")
    expected_output = entry.get("expectedOutput")

    # Skip synthetic target metadata cards (not executable language code).
    if source_kind == "demo:webassembly-target" and snippet_code.lstrip().startswith("# Declared targets:"):
        return {
            "id": entry.get("id"),
            "language": entry.get("language"),
            "source": source_kind,
            "display_mode": display_mode,
            "status": "skipped_metadata_snippet",
        }

    workdir = Path(tempfile.mkdtemp(prefix="codework-example-"))
    try:
        source_file = workdir / f"example{recipe.extension}"
        artifact_file = workdir / "program"
        source_file.write_text(snippet_code, encoding="utf-8")

        replacements = {
            "source": str(source_file),
            "artifact": str(artifact_file),
            "workdir": str(workdir),
        }

        if display_mode == "declaration" and recipe.declaration_check_command:
            check_args = [part.format(**replacements) for part in recipe.declaration_check_command]
            exit_code, _stdout, stderr, timed_out = run_sandboxed(
                check_args, workdir, sandbox_mode, timeout_seconds
            )
            if timed_out or exit_code != 0:
                return {
                    "id": entry.get("id"),
                    "language": entry.get("language"),
                    "source": source_kind,
                    "display_mode": display_mode,
                    "status": "syntax_error",
                    "timed_out": timed_out,
                    "exit_code": exit_code,
                    "stderr": stderr.strip()[:600],
                }
            return {
                "id": entry.get("id"),
                "language": entry.get("language"),
                "source": source_kind,
                "display_mode": display_mode,
                "status": "passed",
                "mode": "syntax_checked",
            }

        if recipe.compile_command:
            compile_args = [part.format(**replacements) for part in recipe.compile_command]
            exit_code, stdout, stderr, timed_out = run_sandboxed(
                compile_args, workdir, sandbox_mode, timeout_seconds
            )
            if timed_out or exit_code != 0:
                return {
                    "id": entry.get("id"),
                    "language": entry.get("language"),
                    "source": source_kind,
                    "display_mode": display_mode,
                    "status": "compile_error",
                    "timed_out": timed_out,
                    "exit_code": exit_code,
                    "stderr": stderr.strip()[:600],
                }

        if recipe.compile_only or not recipe.run_command:
            return {
                "id": entry.get("id"),
                "language": entry.get("language"),
                "source": source_kind,
                "display_mode": display_mode,
                "status": "passed",
                "mode": "compile_checked",
            }

        run_args = [part.format(**replacements) for part in recipe.run_command]
        exit_code, stdout, stderr, timed_out = run_sandboxed(
            run_args, workdir, sandbox_mode, timeout_seconds
        )
        if timed_out or exit_code != 0:
            return {
                "id": entry.get("id"),
                "language": entry.get("language"),
                "source": source_kind,
                "display_mode": display_mode,
                "status": "runtime_error",
                "timed_out": timed_out,
                "exit_code": exit_code,
                "stderr": stderr.strip()[:600],
            }

        if isinstance(expected_output, str) and expected_output.strip():
            actual_normalized = stdout.strip().replace("\r\n", "\n")
            expected_normalized = expected_output.strip().replace("\r\n", "\n")
            if actual_normalized != expected_normalized:
                return {
                    "id": entry.get("id"),
                    "language": entry.get("language"),
                    "source": source_kind,
                    "display_mode": display_mode,
                    "status": "output_mismatch",
                    "expected": expected_normalized[:200],
                    "actual": actual_normalized[:200],
                }

        return {
            "id": entry.get("id"),
            "language": entry.get("language"),
            "source": source_kind,
            "display_mode": display_mode,
            "status": "passed",
            "mode": "executed",
            "stdout_preview": stdout.strip()[:200],
        }
    finally:
        shutil.rmtree(workdir, ignore_errors=True)


def main() -> int:
    parser = argparse.ArgumentParser(description="Verify code.surf snippets inside a strict zero-network sandbox.")
    parser.add_argument("--manifest", required=True, help="Path to exported code-examples-manifest.json")
    parser.add_argument("--output", required=True, help="Output JSON verification report path")
    parser.add_argument("--languages", default="", help="Optional comma-separated language filter")
    parser.add_argument("--sandbox", choices=("strict", "off"), default="strict")
    parser.add_argument("--timeout", type=float, default=15.0, help="Per-snippet timeout in seconds")
    parser.add_argument("--dry-run", action="store_true", help="List runnable languages and counts without executing")
    arguments = parser.parse_args()

    manifest = json.loads(Path(arguments.manifest).read_text(encoding="utf-8"))
    if isinstance(manifest, list):
        entries: list[dict[str, Any]] = manifest
    else:
        entries = manifest.get("entries") or manifest.get("examples") or []

    language_filter = {
        value.strip() for value in arguments.languages.split(",") if value.strip()
    }
    if language_filter:
        entries = [item for item in entries if item.get("language") in language_filter]

    installed_languages: dict[str, bool] = {}
    for slug, recipe in RECIPES.items():
        installed_languages[slug] = shutil.which(recipe.probe_binary) is not None

    if arguments.dry_run:
        runnable = [item for item in entries if installed_languages.get(str(item.get("language")), False)]
        print(
            json.dumps(
                {
                    "total_manifest_entries": len(entries),
                    "runnable_entries": len(runnable),
                    "installed_languages": sorted(slug for slug, ok in installed_languages.items() if ok),
                },
                indent=2,
            )
        )
        return 0

    results: list[dict[str, Any]] = []
    passed = 0
    failed = 0
    skipped = 0

    for entry in entries:
        language = str(entry.get("language", ""))
        recipe = RECIPES.get(language)
        if recipe is None or not installed_languages.get(language, False):
            skipped += 1
            results.append(
                {
                    "id": entry.get("id"),
                    "language": language,
                    "kind": entry.get("kind"),
                    "status": "skipped_missing_toolchain",
                }
            )
            continue

        outcome = verify_snippet(entry, recipe, arguments.sandbox, arguments.timeout)
        results.append(outcome)
        if outcome["status"] == "passed":
            passed += 1
        elif str(outcome["status"]).startswith("skipped_"):
            skipped += 1
        else:
            failed += 1

    report = {
        "schema_version": 1,
        "platform": f"{platform.system().lower()}-{platform.machine()}",
        "sandbox": arguments.sandbox,
        "summary": {
            "total": len(entries),
            "passed": passed,
            "failed": failed,
            "skipped_missing_toolchain": skipped,
        },
        "results": results,
    }
    output_path = Path(arguments.output)
    output_path.parent.mkdir(parents=True, exist_ok=True)
    output_path.write_text(json.dumps(report, indent=2) + "\n", encoding="utf-8")
    print(f"examples verified: {passed} passed, {failed} failed, {skipped} skipped -> {output_path}")
    return 0


if __name__ == "__main__":
    sys.exit(main())

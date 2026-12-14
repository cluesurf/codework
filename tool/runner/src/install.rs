//! Cross-platform language toolchain installer driven by `base/toolchains.json`.
//!
//! Runs identically on macOS, Linux, and Windows using direct `std::process::Command`
//! argv execution (zero shell interpolation) and transparent `$ <command>` logging.

use serde::Deserialize;
use std::collections::BTreeSet;
use std::fs;
use std::path::{Path, PathBuf};
use std::process::{Command, ExitCode, Stdio};

#[derive(Debug, Clone, Copy, PartialEq, Eq)]
pub enum TargetPlatform {
    MacOs,
    Linux,
    Windows,
}

impl TargetPlatform {
    pub fn current() -> Self {
        if cfg!(target_os = "macos") {
            Self::MacOs
        } else if cfg!(target_os = "windows") {
            Self::Windows
        } else {
            Self::Linux
        }
    }

    pub fn as_str(self) -> &'static str {
        match self {
            Self::MacOs => "macos",
            Self::Linux => "linux",
            Self::Windows => "windows",
        }
    }
}

#[derive(Debug, Clone, Deserialize)]
pub struct RecipeEntry {
    pub manager: String,
    #[serde(default)]
    pub package: Option<String>,
    #[serde(default)]
    pub program: Option<String>,
    #[serde(default)]
    pub arguments: Vec<String>,
}

#[derive(Debug, Clone, Deserialize)]
pub struct ToolchainEntry {
    pub slug: String,
    pub name: String,
    pub family: String,
    pub probe: Vec<String>,
    #[serde(default)]
    pub probe_allow_nonzero: bool,
    #[serde(default)]
    pub macos: Vec<RecipeEntry>,
    #[serde(default)]
    pub linux: Vec<RecipeEntry>,
    #[serde(default)]
    pub windows: Vec<RecipeEntry>,
    #[serde(default)]
    pub manual: Option<String>,
}

impl ToolchainEntry {
    pub fn recipes_for(&self, platform: TargetPlatform) -> &[RecipeEntry] {
        match platform {
            TargetPlatform::MacOs => &self.macos,
            TargetPlatform::Linux => &self.linux,
            TargetPlatform::Windows => &self.windows,
        }
    }
}

#[derive(Debug, Clone, Deserialize)]
pub struct ToolchainCatalog {
    pub schema_version: u32,
    pub toolchains: Vec<ToolchainEntry>,
}

#[derive(Debug, Clone, PartialEq, Eq)]
pub struct ResolvedCommand {
    pub program: String,
    pub arguments: Vec<String>,
}

impl ResolvedCommand {
    pub fn display(&self) -> String {
        if self.arguments.is_empty() {
            self.program.clone()
        } else {
            format!("{} {}", self.program, self.arguments.join(" "))
        }
    }
}

#[derive(Debug, Default)]
pub struct InstallOptions {
    pub names: Vec<String>,
    pub families: Vec<String>,
    pub select_all: bool,
    pub check_only: bool,
    pub list_only: bool,
    pub dry_run: bool,
    pub assume_yes: bool,
    pub preferred_manager: Option<String>,
    pub root_directory: Option<PathBuf>,
    pub show_help: bool,
}

const KNOWN_MANAGERS: &[&str] = &[
    "mise",
    "brew",
    "brew_cask",
    "apt",
    "dnf",
    "pacman",
    "winget",
    "scoop",
    "choco",
    "rustup",
    "cargo",
    "npm",
    "pipx",
    "pip",
    "dotnet",
    "opam",
    "elan",
    "ghcup",
    "command",
];

pub fn load_catalog(root_directory: &Path) -> Result<ToolchainCatalog, String> {
    let catalog_path = root_directory.join("base").join("toolchains.json");
    let raw_text = fs::read_to_string(&catalog_path)
        .map_err(|error| format!("failed to read {}: {error}", catalog_path.display()))?;
    serde_json::from_str(&raw_text)
        .map_err(|error| format!("failed to parse {}: {error}", catalog_path.display()))
}

pub fn print_install_usage() {
    eprintln!(
        "usage:\n  \
         test install --name <slug[,slug2,...]> [--dry-run] [--yes] [--manager <manager>]\n  \
         test install --family <family[,family2,...]> [--dry-run] [--yes] [--manager <manager>]\n  \
         test install --all [--dry-run] [--yes] [--manager <manager>]\n  \
         test install --check [--name <slugs>] [--family <families>]\n  \
         test install --list [--family <families>]\n\n\
         options:\n  \
         --name <slugs>        Comma-separated language slugs to install or check (repeatable)\n  \
         --language <slugs>    Alias for --name\n  \
         --family <families>   Filter by family (systems, scripting, jvm-dotnet, functional, ...)\n  \
         --all                 Select every language in base/toolchains.json\n  \
         --check               Probe installed versions and show missing install commands\n  \
         --list                List all registered languages and their install commands\n  \
         --dry-run             Print exact commands without executing them\n  \
         --yes                 Pass non-interactive confirmation flags (apt -y, winget accept, ...)\n  \
         --manager <name>      Restrict to one manager (auto, mise, brew, apt, dnf, pacman, winget, scoop, choco, ...)\n  \
         --root <directory>    Override codework repository root\n  \
         --help, -h            Show this help message"
    );
}

fn append_csv(target: &mut Vec<String>, raw: &str) {
    for part in raw.split(',') {
        let normalized = part.trim().to_ascii_lowercase();
        if !normalized.is_empty() && !target.contains(&normalized) {
            target.push(normalized);
        }
    }
}

pub fn parse_install_options(arguments: &[String]) -> Result<InstallOptions, String> {
    let mut options = InstallOptions::default();
    let mut index = 0;

    while index < arguments.len() {
        let token = arguments[index].as_str();
        let next_value = |flag: &str, cursor: &mut usize| -> Result<String, String> {
            *cursor += 1;
            arguments
                .get(*cursor)
                .cloned()
                .ok_or_else(|| format!("missing value for {flag}"))
        };

        match token {
            "--name" | "--language" => {
                let value = next_value(token, &mut index)?;
                append_csv(&mut options.names, &value);
            }
            "--family" => {
                let value = next_value(token, &mut index)?;
                append_csv(&mut options.families, &value);
            }
            "--manager" => {
                let value = next_value(token, &mut index)?.trim().to_ascii_lowercase();
                if value != "auto" {
                    options.preferred_manager = Some(value);
                }
            }
            "--root" => {
                let value = next_value(token, &mut index)?;
                options.root_directory = Some(PathBuf::from(value));
            }
            "--all" => options.select_all = true,
            "--check" => options.check_only = true,
            "--list" => options.list_only = true,
            "--dry-run" => options.dry_run = true,
            "--yes" => options.assume_yes = true,
            "--help" | "-h" => options.show_help = true,
            value if value.starts_with("--name=") || value.starts_with("--language=") => {
                let (_, right) = value.split_once('=').unwrap_or(("", ""));
                append_csv(&mut options.names, right);
            }
            value if value.starts_with("--family=") => {
                let (_, right) = value.split_once('=').unwrap_or(("", ""));
                append_csv(&mut options.families, right);
            }
            value if value.starts_with("--manager=") => {
                let (_, right) = value.split_once('=').unwrap_or(("", ""));
                let normalized = right.trim().to_ascii_lowercase();
                if normalized != "auto" && !normalized.is_empty() {
                    options.preferred_manager = Some(normalized);
                }
            }
            other => return Err(format!("unknown install option \"{other}\"")),
        }
        index += 1;
    }

    if let Some(manager) = &options.preferred_manager
        && !KNOWN_MANAGERS.contains(&manager.as_str())
    {
        return Err(format!(
            "unknown package manager \"{manager}\" (expected one of: auto, {})",
            KNOWN_MANAGERS.join(", ")
        ));
    }

    if !options.show_help
        && options.names.is_empty()
        && options.families.is_empty()
        && !options.select_all
    {
        if options.check_only || options.list_only {
            options.select_all = true;
        } else {
            return Err("specify --name <slugs>, --family <families>, --all, --check, or --list".to_string());
        }
    }

    Ok(options)
}

fn find_in_path(program: &str) -> bool {
    if program.is_empty() {
        return false;
    }
    let candidate = Path::new(program);
    if candidate.components().count() > 1 {
        return candidate.is_file();
    }
    let Some(path_variable) = std::env::var_os("PATH") else {
        return false;
    };

    #[cfg(windows)]
    let extensions: Vec<String> = std::env::var("PATHEXT")
        .unwrap_or_else(|_| ".COM;.EXE;.BAT;.CMD".to_string())
        .split(';')
        .map(|item| item.trim().to_ascii_lowercase())
        .filter(|item| !item.is_empty())
        .collect();

    for directory in std::env::split_paths(&path_variable) {
        let direct = directory.join(program);
        if is_executable_file(&direct) {
            return true;
        }
        #[cfg(windows)]
        {
            for extension in &extensions {
                let with_extension = directory.join(format!("{program}{extension}"));
                if with_extension.is_file() {
                    return true;
                }
            }
        }
    }
    false
}

#[cfg(unix)]
fn is_executable_file(path: &Path) -> bool {
    use std::os::unix::fs::PermissionsExt;
    fs::metadata(path)
        .map(|metadata| metadata.is_file() && (metadata.permissions().mode() & 0o111 != 0))
        .unwrap_or(false)
}

#[cfg(not(unix))]
fn is_executable_file(path: &Path) -> bool {
    path.is_file()
}

fn manager_binary(manager: &str) -> &str {
    match manager {
        "brew_cask" => "brew",
        "apt" => "apt-get",
        other => other,
    }
}

fn detect_available_managers(platform: TargetPlatform) -> BTreeSet<String> {
    let candidates: &[&str] = match platform {
        TargetPlatform::MacOs => &[
            "mise", "brew", "rustup", "cargo", "npm", "pipx", "pip", "dotnet", "opam", "elan", "ghcup",
        ],
        TargetPlatform::Linux => &[
            "mise", "apt", "dnf", "pacman", "brew", "rustup", "cargo", "npm", "pipx", "pip", "dotnet",
            "opam", "elan", "ghcup",
        ],
        TargetPlatform::Windows => &[
            "mise", "winget", "scoop", "choco", "rustup", "cargo", "npm", "pipx", "pip", "dotnet",
            "opam", "elan", "ghcup",
        ],
    };

    let mut available = BTreeSet::new();
    for &manager in candidates {
        if find_in_path(manager_binary(manager)) {
            available.insert(manager.to_string());
            if manager == "brew" {
                available.insert("brew_cask".to_string());
            }
        }
    }
    available
}

fn needs_sudo(platform: TargetPlatform) -> bool {
    if platform != TargetPlatform::Linux {
        return false;
    }
    #[cfg(unix)]
    {
        // SAFETY: `geteuid` is an async-signal-safe POSIX query with no preconditions.
        let effective_uid = unsafe { libc::geteuid() };
        effective_uid != 0 && find_in_path("sudo")
    }
    #[cfg(not(unix))]
    {
        false
    }
}

pub fn build_command(
    recipe: &RecipeEntry,
    platform: TargetPlatform,
    assume_yes: bool,
    use_sudo: bool,
) -> Option<ResolvedCommand> {
    let mut program: String;
    let mut arguments: Vec<String> = Vec::new();
    let package = recipe.package.as_deref().unwrap_or("");

    let wrap_sudo = |base_program: &str, base_arguments: Vec<String>| -> ResolvedCommand {
        if use_sudo && platform == TargetPlatform::Linux {
            let mut full = Vec::with_capacity(base_arguments.len() + 1);
            full.push(base_program.to_string());
            full.extend(base_arguments);
            ResolvedCommand {
                program: "sudo".to_string(),
                arguments: full,
            }
        } else {
            ResolvedCommand {
                program: base_program.to_string(),
                arguments: base_arguments,
            }
        }
    };

    match recipe.manager.as_str() {
        "brew" => {
            program = "brew".to_string();
            arguments.extend(["install".to_string(), package.to_string()]);
            arguments.extend(recipe.arguments.iter().cloned());
            Some(ResolvedCommand { program, arguments })
        }
        "brew_cask" => {
            program = "brew".to_string();
            arguments.extend([
                "install".to_string(),
                "--cask".to_string(),
                package.to_string(),
            ]);
            arguments.extend(recipe.arguments.iter().cloned());
            Some(ResolvedCommand { program, arguments })
        }
        "apt" => {
            arguments.push("install".to_string());
            if assume_yes {
                arguments.push("-y".to_string());
            }
            arguments.push(package.to_string());
            arguments.extend(recipe.arguments.iter().cloned());
            Some(wrap_sudo("apt-get", arguments))
        }
        "dnf" => {
            arguments.push("install".to_string());
            if assume_yes {
                arguments.push("-y".to_string());
            }
            arguments.push(package.to_string());
            arguments.extend(recipe.arguments.iter().cloned());
            Some(wrap_sudo("dnf", arguments))
        }
        "pacman" => {
            arguments.push("-S".to_string());
            if assume_yes {
                arguments.push("--noconfirm".to_string());
            }
            arguments.push(package.to_string());
            arguments.extend(recipe.arguments.iter().cloned());
            Some(wrap_sudo("pacman", arguments))
        }
        "winget" => {
            program = "winget".to_string();
            arguments.extend([
                "install".to_string(),
                "--id".to_string(),
                package.to_string(),
                "--exact".to_string(),
            ]);
            if assume_yes {
                arguments.push("--accept-package-agreements".to_string());
                arguments.push("--accept-source-agreements".to_string());
            }
            arguments.extend(recipe.arguments.iter().cloned());
            Some(ResolvedCommand { program, arguments })
        }
        "scoop" => {
            program = "scoop".to_string();
            arguments.extend(["install".to_string(), package.to_string()]);
            arguments.extend(recipe.arguments.iter().cloned());
            Some(ResolvedCommand { program, arguments })
        }
        "choco" => {
            program = "choco".to_string();
            arguments.push("install".to_string());
            if assume_yes {
                arguments.push("-y".to_string());
            }
            arguments.push(package.to_string());
            arguments.extend(recipe.arguments.iter().cloned());
            Some(ResolvedCommand { program, arguments })
        }
        "mise" => {
            program = "mise".to_string();
            arguments.extend([
                "use".to_string(),
                "--global".to_string(),
                package.to_string(),
            ]);
            arguments.extend(recipe.arguments.iter().cloned());
            Some(ResolvedCommand { program, arguments })
        }
        "rustup" => {
            program = "rustup".to_string();
            arguments.extend([
                "toolchain".to_string(),
                "install".to_string(),
                package.to_string(),
            ]);
            arguments.extend(recipe.arguments.iter().cloned());
            Some(ResolvedCommand { program, arguments })
        }
        "cargo" => {
            program = "cargo".to_string();
            arguments.extend(["install".to_string(), package.to_string()]);
            arguments.extend(recipe.arguments.iter().cloned());
            Some(ResolvedCommand { program, arguments })
        }
        "npm" => {
            program = "npm".to_string();
            arguments.extend(["install".to_string(), "-g".to_string(), package.to_string()]);
            arguments.extend(recipe.arguments.iter().cloned());
            Some(ResolvedCommand { program, arguments })
        }
        "pipx" => {
            program = "pipx".to_string();
            arguments.extend(["install".to_string(), package.to_string()]);
            arguments.extend(recipe.arguments.iter().cloned());
            Some(ResolvedCommand { program, arguments })
        }
        "pip" => {
            program = "pip".to_string();
            arguments.extend([
                "install".to_string(),
                "--user".to_string(),
                package.to_string(),
            ]);
            arguments.extend(recipe.arguments.iter().cloned());
            Some(ResolvedCommand { program, arguments })
        }
        "dotnet" => {
            program = "dotnet".to_string();
            arguments.extend([
                "tool".to_string(),
                "install".to_string(),
                "--global".to_string(),
                package.to_string(),
            ]);
            arguments.extend(recipe.arguments.iter().cloned());
            Some(ResolvedCommand { program, arguments })
        }
        "opam" => {
            program = "opam".to_string();
            arguments.push("install".to_string());
            if assume_yes {
                arguments.push("-y".to_string());
            }
            arguments.push(package.to_string());
            arguments.extend(recipe.arguments.iter().cloned());
            Some(ResolvedCommand { program, arguments })
        }
        "elan" => {
            program = "elan".to_string();
            arguments.extend([
                "toolchain".to_string(),
                "install".to_string(),
                package.to_string(),
            ]);
            arguments.extend(recipe.arguments.iter().cloned());
            Some(ResolvedCommand { program, arguments })
        }
        "ghcup" => {
            program = "ghcup".to_string();
            arguments.extend(["install".to_string(), package.to_string()]);
            arguments.extend(recipe.arguments.iter().cloned());
            Some(ResolvedCommand { program, arguments })
        }
        "command" => {
            let binary = recipe.program.as_deref()?;
            if binary.is_empty() {
                return None;
            }
            Some(ResolvedCommand {
                program: binary.to_string(),
                arguments: recipe.arguments.clone(),
            })
        }
        _ => None,
    }
}

fn select_recipe<'a>(
    entry: &'a ToolchainEntry,
    platform: TargetPlatform,
    available_managers: &BTreeSet<String>,
    preferred_manager: Option<&str>,
) -> (Option<&'a RecipeEntry>, Option<&'a RecipeEntry>) {
    let matching: Vec<&RecipeEntry> = entry
        .recipes_for(platform)
        .iter()
        .filter(|recipe| preferred_manager.is_none_or(|wanted| recipe.manager == wanted))
        .collect();

    let executable = matching.iter().copied().find(|recipe| {
        if recipe.manager == "command" {
            recipe.program.as_deref().is_some_and(find_in_path)
        } else {
            available_managers.contains(&recipe.manager)
        }
    });

    (executable, matching.first().copied())
}

fn probe_entry(entry: &ToolchainEntry) -> Option<String> {
    let program = entry.probe.first()?;
    if !find_in_path(program) {
        return None;
    }

    let output = Command::new(program)
        .args(&entry.probe[1..])
        .stdin(Stdio::null())
        .stdout(Stdio::piped())
        .stderr(Stdio::piped())
        .output()
        .ok()?;

    if !output.status.success() && !entry.probe_allow_nonzero {
        return None;
    }

    let combined = format!(
        "{}\n{}",
        String::from_utf8_lossy(&output.stdout),
        String::from_utf8_lossy(&output.stderr)
    );
    let first_line = combined
        .lines()
        .map(str::trim)
        .find(|line| !line.is_empty())
        .unwrap_or("installed");

    let truncated: String = first_line.chars().take(72).collect();
    Some(truncated)
}

fn execute_transparent(command: &ResolvedCommand, dry_run: bool) -> Result<(), i32> {
    println!("  $ {}", command.display());
    if dry_run {
        return Ok(());
    }
    let status = Command::new(&command.program)
        .args(&command.arguments)
        .status()
        .map_err(|_| 1)?;
    if status.success() {
        Ok(())
    } else {
        Err(status.code().unwrap_or(1))
    }
}

pub fn run_install_command(arguments: &[String], resolve_root: impl Fn(Option<&Path>) -> Result<PathBuf, String>) -> ExitCode {
    let options = match parse_install_options(arguments) {
        Ok(parsed) => parsed,
        Err(error) => {
            eprintln!("install: {error}");
            print_install_usage();
            return ExitCode::from(2);
        }
    };

    if options.show_help {
        print_install_usage();
        return ExitCode::SUCCESS;
    }

    let root_directory = match resolve_root(options.root_directory.as_deref()) {
        Ok(root) => root,
        Err(error) => {
            eprintln!("install: {error}");
            return ExitCode::from(1);
        }
    };

    let catalog = match load_catalog(&root_directory) {
        Ok(loaded) => loaded,
        Err(error) => {
            eprintln!("install: {error}");
            return ExitCode::from(1);
        }
    };

    let known_slugs: BTreeSet<&str> = catalog.toolchains.iter().map(|entry| entry.slug.as_str()).collect();
    let known_families: BTreeSet<&str> = catalog.toolchains.iter().map(|entry| entry.family.as_str()).collect();

    let mut validation_failed = false;
    for requested in &options.names {
        if !known_slugs.contains(requested.as_str()) {
            if root_directory.join("base").join(requested).is_dir() {
                eprintln!("install: \"{requested}\" exists in base/ but has no recipe yet in base/toolchains.json");
            } else {
                eprintln!("install: unknown language \"{requested}\"");
            }
            validation_failed = true;
        }
    }
    for family in &options.families {
        if !known_families.contains(family.as_str()) {
            let list: Vec<&str> = known_families.iter().copied().collect();
            eprintln!("install: unknown family \"{family}\" (available: {})", list.join(", "));
            validation_failed = true;
        }
    }
    if validation_failed {
        return ExitCode::from(2);
    }

    let platform = TargetPlatform::current();
    let available_managers = detect_available_managers(platform);
    let use_sudo = needs_sudo(platform);
    let manager_summary = if available_managers.is_empty() {
        "none".to_string()
    } else {
        available_managers.iter().cloned().collect::<Vec<_>>().join(", ")
    };

    println!(
        "Platform: {} | Managers: {} | Catalog: {} languages\n",
        platform.as_str(),
        manager_summary,
        catalog.toolchains.len()
    );

    let mut count_present = 0usize;
    let mut count_installed = 0usize;
    let mut count_planned = 0usize;
    let mut count_skipped = 0usize;
    let mut count_manual = 0usize;
    let mut count_failed = 0usize;
    let mut apt_updated = false;

    for entry in &catalog.toolchains {
        if !options.select_all {
            let name_match = options.names.iter().any(|name| name == &entry.slug);
            let family_match = options.families.iter().any(|family| family == &entry.family);
            if !name_match && !family_match {
                continue;
            }
        }

        let (executable, fallback) = select_recipe(
            entry,
            platform,
            &available_managers,
            options.preferred_manager.as_deref(),
        );
        let chosen_recipe = executable.or(fallback);

        if options.list_only && !options.check_only {
            match chosen_recipe.and_then(|recipe| build_command(recipe, platform, options.assume_yes, use_sudo)) {
                Some(command) => {
                    println!("  {:<20} {:<12} {}", entry.slug, entry.family, command.display());
                    count_planned += 1;
                }
                None => match &entry.manual {
                    Some(manual) => {
                        println!("  {:<20} {:<12} manual: {manual}", entry.slug, entry.family);
                        count_manual += 1;
                    }
                    None => {
                        println!("  {:<20} {:<12} unavailable on {}", entry.slug, entry.family, platform.as_str());
                        count_skipped += 1;
                    }
                },
            }
            continue;
        }

        if let Some(version) = probe_entry(entry) {
            count_present += 1;
            if options.check_only {
                println!("  INSTALLED   {:<20} {:<12} {version}", entry.slug, entry.family);
            } else {
                println!("  SKIP        {:<20} already installed ({version})", entry.slug);
            }
            continue;
        }

        if options.check_only {
            match chosen_recipe.and_then(|recipe| build_command(recipe, platform, options.assume_yes, use_sudo)) {
                Some(command) => {
                    println!("  MISSING     {:<20} {:<12} {}", entry.slug, entry.family, command.display());
                    count_planned += 1;
                }
                None => match &entry.manual {
                    Some(manual) => {
                        println!("  MANUAL      {:<20} {:<12} {manual}", entry.slug, entry.family);
                        count_manual += 1;
                    }
                    None => {
                        println!("  SKIP        {:<20} {:<12} unavailable on {}", entry.slug, entry.family, platform.as_str());
                        count_skipped += 1;
                    }
                },
            }
            continue;
        }

        let Some(recipe) = executable else {
            if let Some(manual) = &entry.manual {
                count_manual += 1;
                println!("  MANUAL      {:<20} {manual}", entry.slug);
            } else if let Some(missing_manager_recipe) = fallback {
                count_skipped += 1;
                println!(
                    "  SKIP        {:<20} requires \"{}\" (not installed on PATH)",
                    entry.slug, missing_manager_recipe.manager
                );
            } else {
                count_skipped += 1;
                println!("  SKIP        {:<20} unavailable on {}", entry.slug, platform.as_str());
            }
            continue;
        };

        let Some(command) = build_command(recipe, platform, options.assume_yes, use_sudo) else {
            count_skipped += 1;
            println!("  SKIP        {:<20} unsupported recipe \"{}\"", entry.slug, recipe.manager);
            continue;
        };

        if options.dry_run {
            println!("  DRY-RUN     {} ({})", entry.slug, entry.name);
        } else {
            println!("  INSTALL     {} ({})", entry.slug, entry.name);
        }

        if recipe.manager == "apt" && !apt_updated {
            apt_updated = true;
            let update_command = if use_sudo {
                ResolvedCommand {
                    program: "sudo".to_string(),
                    arguments: vec!["apt-get".to_string(), "update".to_string()],
                }
            } else {
                ResolvedCommand {
                    program: "apt-get".to_string(),
                    arguments: vec!["update".to_string()],
                }
            };
            if let Err(code) = execute_transparent(&update_command, options.dry_run) {
                count_failed += 1;
                eprintln!("  FAILED      {:<20} apt-get update exited with {code}", entry.slug);
                continue;
            }
        }

        match execute_transparent(&command, options.dry_run) {
            Ok(()) => {
                if options.dry_run {
                    count_planned += 1;
                } else {
                    count_installed += 1;
                }
            }
            Err(code) => {
                count_failed += 1;
                eprintln!("  FAILED      {:<20} exit code {code}", entry.slug);
            }
        }
    }

    println!();
    if options.list_only && !options.check_only {
        println!(
            "Summary: {count_planned} installable, {count_skipped} skipped/unavailable, {count_manual} manual"
        );
    } else if options.check_only {
        println!(
            "Summary: {count_present} installed, {count_planned} missing, {count_skipped} skipped/unavailable, {count_manual} manual"
        );
    } else if options.dry_run {
        println!(
            "Dry run summary: {count_present} already present, {count_planned} would install, {count_skipped} skipped, {count_manual} manual"
        );
    } else {
        println!(
            "Summary: {count_installed} installed, {count_present} already present, {count_skipped} skipped, {count_manual} manual, {count_failed} failed"
        );
    }

    if count_failed > 0 {
        ExitCode::from(1)
    } else {
        ExitCode::SUCCESS
    }
}

#[cfg(test)]
mod tests {
    use super::*;

    #[test]
    fn builds_platform_native_commands_cleanly() {
        let brew = RecipeEntry {
            manager: "brew".to_string(),
            package: Some("zig".to_string()),
            program: None,
            arguments: vec![],
        };
        assert_eq!(
            build_command(&brew, TargetPlatform::MacOs, false, false)
                .unwrap()
                .display(),
            "brew install zig"
        );

        let apt = RecipeEntry {
            manager: "apt".to_string(),
            package: Some("golang-go".to_string()),
            program: None,
            arguments: vec![],
        };
        assert_eq!(
            build_command(&apt, TargetPlatform::Linux, true, true)
                .unwrap()
                .display(),
            "sudo apt-get install -y golang-go"
        );

        let winget = RecipeEntry {
            manager: "winget".to_string(),
            package: Some("Zig.Zig".to_string()),
            program: None,
            arguments: vec![],
        };
        assert_eq!(
            build_command(&winget, TargetPlatform::Windows, true, false)
                .unwrap()
                .display(),
            "winget install --id Zig.Zig --exact --accept-package-agreements --accept-source-agreements"
        );
    }

    #[test]
    fn parses_install_flags_consistently() {
        let parsed = parse_install_options(&[
            "--name".to_string(),
            "go,rust,zig".to_string(),
            "--dry-run".to_string(),
            "--yes".to_string(),
            "--manager=brew".to_string(),
        ])
        .expect("parse install flags");
        assert_eq!(parsed.names, vec!["go", "rust", "zig"]);
        assert!(parsed.dry_run);
        assert!(parsed.assume_yes);
        assert_eq!(parsed.preferred_manager.as_deref(), Some("brew"));
    }
}

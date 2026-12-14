//! Parser and validator for `base/toolchains.toml` (tested by `cargo test`).

use std::collections::{BTreeMap, BTreeSet};
use std::fs;
use std::path::Path;

pub const FAMILY_ORDER: &[&str] = &[
    "systems",
    "managed",
    "scripting",
    "functional",
    "formal",
    "data",
    "hardware",
    "contracts",
    "emerging-2026",
];

const ALLOWED_MANAGER_KEYS: &[&str] = &[
    "rustup",
    "ghcup",
    "elan",
    "brew",
    "brew_cask",
    "apt",
    "dnf",
    "pacman",
    "winget",
    "scoop",
    "choco",
    "cargo",
    "npm",
    "pipx",
    "pip",
    "dotnet",
    "opam",
];

#[derive(Debug, Clone, Default)]
pub struct ToolchainSpec {
    pub slug: String,
    pub name: String,
    pub family: String,
    pub runtime: bool,
    pub probe: Vec<String>,
    pub probe_allow_nonzero: bool,
    pub companions: Vec<String>,
    pub managers: BTreeMap<String, Vec<String>>,
    pub macos_command: Vec<String>,
    pub linux_command: Vec<String>,
    pub linux_arm64_command: Vec<String>,
    pub linux_x64_command: Vec<String>,
    pub linux_installer: Option<String>,
    pub unix_script: Option<String>,
    pub unix_script_arguments: Vec<String>,
    pub manual: Option<String>,
}

fn unescape_toml_string(raw: &str, line_number: usize) -> Result<String, String> {
    let trimmed = raw.trim();
    if trimmed.len() < 2 || !trimmed.starts_with('"') || !trimmed.ends_with('"') {
        return Err(format!("line {line_number}: expected double-quoted string, got {trimmed}"));
    }
    let inner = &trimmed[1..trimmed.len() - 1];
    let mut output = String::with_capacity(inner.len());
    let mut chars = inner.chars();
    while let Some(character) = chars.next() {
        if character != '\\' {
            output.push(character);
            continue;
        }
        match chars.next() {
            Some('"') => output.push('"'),
            Some('\\') => output.push('\\'),
            Some('n') => output.push('\n'),
            Some('r') => output.push('\r'),
            Some('t') => output.push('\t'),
            Some(other) => return Err(format!("line {line_number}: unsupported escape \\{other}")),
            None => return Err(format!("line {line_number}: dangling backslash in string")),
        }
    }
    Ok(output)
}

fn parse_toml_string_array(raw: &str, line_number: usize) -> Result<Vec<String>, String> {
    let trimmed = raw.trim();
    if !trimmed.starts_with('[') || !trimmed.ends_with(']') {
        return Err(format!("line {line_number}: expected string array [...], got {trimmed}"));
    }
    let inner = trimmed[1..trimmed.len() - 1].trim();
    if inner.is_empty() {
        return Ok(Vec::new());
    }
    let mut items = Vec::new();
    let mut bytes = inner.as_bytes().iter().enumerate().peekable();
    while let Some(&(start_index, &byte)) = bytes.peek() {
        if byte.is_ascii_whitespace() || byte == b',' {
            bytes.next();
            continue;
        }
        if byte != b'"' {
            return Err(format!("line {line_number}: expected quoted string at offset {start_index}"));
        }
        bytes.next();
        let mut end_index = None;
        let mut escaped = false;
        for (cursor, &current) in bytes.by_ref() {
            if escaped {
                escaped = false;
                continue;
            }
            if current == b'\\' {
                escaped = true;
            } else if current == b'"' {
                end_index = Some(cursor);
                break;
            }
        }
        let Some(close) = end_index else {
            return Err(format!("line {line_number}: unterminated string in array"));
        };
        items.push(unescape_toml_string(&inner[start_index..=close], line_number)?);
    }
    Ok(items)
}

pub fn load_toolchains(root_directory: &Path) -> Result<Vec<ToolchainSpec>, String> {
    let toml_path = root_directory.join("base").join("toolchains.toml");
    let source = fs::read_to_string(&toml_path)
        .map_err(|error| format!("failed to read {}: {error}", toml_path.display()))?;

    let mut entries = Vec::new();
    let mut current: Option<ToolchainSpec> = None;

    for (index, raw_line) in source.lines().enumerate() {
        let line_number = index + 1;
        let trimmed = raw_line.trim();
        if trimmed.is_empty() || trimmed.starts_with('#') {
            continue;
        }
        if trimmed.starts_with('[') && trimmed.ends_with(']') {
            if let Some(finished) = current.take() {
                entries.push(finished);
            }
            let raw_header = trimmed[1..trimmed.len() - 1].trim();
            let slug = if raw_header.starts_with('"') {
                unescape_toml_string(raw_header, line_number)?
            } else {
                raw_header.to_string()
            };
            current = Some(ToolchainSpec {
                slug,
                ..ToolchainSpec::default()
            });
            continue;
        }
        let Some((left, right)) = trimmed.split_once('=') else {
            return Err(format!("line {line_number}: expected key = value, got {trimmed}"));
        };
        let key = left.trim();
        let value = right.trim();
        let Some(entry) = current.as_mut() else {
            return Err(format!("line {line_number}: key \"{key}\" outside any [section]"));
        };
        match key {
            "name" => entry.name = unescape_toml_string(value, line_number)?,
            "family" => entry.family = unescape_toml_string(value, line_number)?,
            "runtime" => entry.runtime = value == "true",
            "probe" => entry.probe = parse_toml_string_array(value, line_number)?,
            "probe_allow_nonzero" => entry.probe_allow_nonzero = value == "true",
            "companions" => entry.companions = parse_toml_string_array(value, line_number)?,
            "macos_command" => entry.macos_command = parse_toml_string_array(value, line_number)?,
            "linux_command" => entry.linux_command = parse_toml_string_array(value, line_number)?,
            "linux_arm64_command" => {
                entry.linux_arm64_command = parse_toml_string_array(value, line_number)?;
            }
            "linux_x64_command" => {
                entry.linux_x64_command = parse_toml_string_array(value, line_number)?;
            }
            "linux_installer" => {
                entry.linux_installer = Some(unescape_toml_string(value, line_number)?);
            }
            "unix_script" => entry.unix_script = Some(unescape_toml_string(value, line_number)?),
            "unix_script_arguments" => {
                entry.unix_script_arguments = parse_toml_string_array(value, line_number)?;
            }
            "manual" => entry.manual = Some(unescape_toml_string(value, line_number)?),
            other if ALLOWED_MANAGER_KEYS.contains(&other) => {
                let packages = if value.starts_with('[') {
                    parse_toml_string_array(value, line_number)?
                } else {
                    vec![unescape_toml_string(value, line_number)?]
                };
                entry.managers.insert(other.to_string(), packages);
            }
            other => {
                return Err(format!("line {line_number}: unknown key \"{other}\" in [{}]", entry.slug));
            }
        }
    }
    if let Some(finished) = current.take() {
        entries.push(finished);
    }
    Ok(entries)
}

pub fn validate_toolchains(entries: &[ToolchainSpec], base_directory: &Path) -> Result<(), String> {
    let forbidden_shell_chars = [';', '&', '|', '`', '$', '(', ')', '<', '>', '\n', '\r'];
    let mut seen_slugs = BTreeSet::new();

    if entries.len() < 100 {
        return Err(format!("expected at least 100 entries in base/toolchains.toml, found {}", entries.len()));
    }

    for entry in entries {
        if entry.slug.trim().is_empty()
            || !entry
                .slug
                .bytes()
                .all(|byte| byte.is_ascii_lowercase() || byte.is_ascii_digit() || byte == b'-')
        {
            return Err(format!("invalid toolchain slug \"{}\"", entry.slug));
        }
        if !seen_slugs.insert(entry.slug.clone()) {
            return Err(format!("duplicate toolchain slug \"{}\"", entry.slug));
        }
        if !entry.runtime && !base_directory.join(&entry.slug).is_dir() {
            return Err(format!("toolchain slug \"{}\" does not match a directory in base/", entry.slug));
        }
        if entry.name.trim().is_empty() {
            return Err(format!("empty name for \"{}\"", entry.slug));
        }
        if !FAMILY_ORDER.contains(&entry.family.as_str()) {
            return Err(format!("unknown family \"{}\" for \"{}\"", entry.family, entry.slug));
        }
        if entry.probe.is_empty() || entry.probe[0].trim().is_empty() {
            return Err(format!("empty probe command for \"{}\"", entry.slug));
        }
        if entry.managers.is_empty()
            && entry.macos_command.is_empty()
            && entry.linux_command.is_empty()
            && entry.linux_arm64_command.is_empty()
            && entry.linux_x64_command.is_empty()
            && entry.linux_installer.is_none()
            && entry.unix_script.is_none()
            && entry.manual.as_deref().unwrap_or("").trim().is_empty()
        {
            return Err(format!("toolchain \"{}\" has neither install managers nor manual guidance", entry.slug));
        }
        for (manager, packages) in &entry.managers {
            if packages.is_empty() {
                return Err(format!("empty package list for \"{}\" ({manager})", entry.slug));
            }
            for package in packages {
                if package.trim().is_empty()
                    || package.chars().any(char::is_whitespace)
                    || package.contains(forbidden_shell_chars)
                {
                    return Err(format!("invalid package \"{package}\" for \"{}\" ({manager})", entry.slug));
                }
            }
        }
        for (label, command_parts) in [
            ("macos_command", &entry.macos_command),
            ("linux_command", &entry.linux_command),
            ("linux_arm64_command", &entry.linux_arm64_command),
            ("linux_x64_command", &entry.linux_x64_command),
            ("unix_script_arguments", &entry.unix_script_arguments),
        ] {
            for part in command_parts {
                if part.trim().is_empty() || part.contains(forbidden_shell_chars) {
                    return Err(format!("invalid {label} element \"{part}\" for \"{}\"", entry.slug));
                }
            }
        }
        if let Some(installer) = &entry.linux_installer
            && (installer.trim().is_empty()
                || !installer
                    .bytes()
                    .all(|byte| byte.is_ascii_lowercase() || byte.is_ascii_digit() || byte == b'-'))
        {
            return Err(format!("invalid linux_installer \"{installer}\" for \"{}\"", entry.slug));
        }
        if let Some(script_url) = &entry.unix_script
            && (!script_url.starts_with("https://")
                || script_url.chars().any(char::is_whitespace)
                || script_url.contains(forbidden_shell_chars))
        {
            return Err(format!("invalid unix_script URL \"{script_url}\" for \"{}\"", entry.slug));
        }
    }
    for entry in entries {
        for companion in &entry.companions {
            if !seen_slugs.contains(companion) {
                return Err(format!(
                    "toolchain \"{}\" references unknown companion \"{}\"",
                    entry.slug, companion
                ));
            }
        }
    }
    Ok(())
}

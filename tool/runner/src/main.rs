//! Native Rust POSIX benchmark orchestrator and measurement runner for `codework`.
//!
//! Subcommands:
//!   test verify           [--language <slug>] [--configuration <slug>] [--benchmark <id>] [--iterations <k>] [--sandbox strict|kernel|off] [--adversarial] [--allow-untrusted-host] [--output <json>]
//!   test bench            [--language <slug>] [--configuration <slug>] [--benchmark <id>] [--runs <n>] [--iterations <k>] [--sandbox strict|kernel|off] [--adversarial] [--allow-untrusted-host] [--output <json>]
//!   test measure          [--runs <n>] [--warmup <n>] [--directory <dir>] [--capture-stdout] -- <command> [arguments...]
//!   test sandbox-selftest [--sandbox strict|kernel] [--json]

mod generate;
mod measure;
mod report;
mod sandbox;
mod server;
#[cfg(test)]
mod toolchains;
mod validate;

use generate::{
    GeneratedFixtures, ensure_fixtures, format_jobs_file, generate_adversarial_expressions,
    generate_adversarial_ppm_scene, generate_jobs, generate_matrix_file, generate_word_corpus,
    random_adversarial_seed,
};
use measure::{execute_command_with_sandbox, probe_toolchain, run_measure_command};
use report::{
    CanonicalResult, ResultStatus, SourceMetrics, build_canonical_report, compute_source_hash,
    extract_compute_microseconds, measure_source, sha256_bytes, summarize_timings,
    write_canonical_report,
};
use sandbox::{
    SandboxMode, SandboxPolicy, check_host_language_trust, run_sandbox_selftest_command,
};
use serde::Deserialize;
use server::JobServer;
use std::collections::{BTreeSet, HashMap};
use std::fs;
use std::path::{Path, PathBuf};
use std::process::ExitCode;
use validate::{
    ValidationCache, validate_binary_trees, validate_concurrent_tasks,
    validate_expression_evaluator, validate_hello_world, validate_image_processing,
    validate_matrix_multiplication, validate_prime_sieve, validate_word_frequency,
};

const BENCHMARKS: &[&str] = &[
    "01-hello-world",
    "02-prime-sieve",
    "03-binary-trees",
    "04-word-frequency",
    "05-matrix-multiplication",
    "06-expression-evaluator",
    "07-concurrent-tasks",
    "08-image-processing",
];

#[derive(Debug, Clone, Copy, PartialEq, Eq)]
enum Profile {
    Verify,
    Bench,
}

impl Profile {
    fn as_str(self) -> &'static str {
        match self {
            Self::Verify => "verify",
            Self::Bench => "bench",
        }
    }
}

#[derive(Debug, Clone, Deserialize)]
#[serde(rename_all = "camelCase")]
struct ConfigurationManifest {
    #[serde(alias = "id")]
    slug: String,
    #[serde(alias = "name")]
    label: String,
    #[serde(default)]
    version_command: Option<Vec<String>>,
    #[serde(default)]
    build_command: Option<Vec<String>>,
    #[serde(default)]
    run_command: Option<Vec<String>>,
    #[serde(default)]
    artifact_file: Option<String>,
    #[serde(default)]
    tags: Vec<String>,
}

#[derive(Debug, Deserialize)]
#[serde(rename_all = "camelCase")]
struct LanguageManifest {
    slug: String,
    name: String,
    #[serde(default, rename = "domainPack")]
    domain_pack: Option<String>,
    #[serde(default, rename = "probeAllowNonZero")]
    probe_allow_nonzero: bool,
    entry: String,
    #[serde(default)]
    code_entry: Option<String>,
    #[serde(default)]
    test_entry: Option<String>,
    #[serde(default)]
    extra_files: Vec<String>,
    version_command: Vec<String>,
    #[serde(default)]
    build_command: Vec<String>,
    run_command: Vec<String>,
    #[serde(default)]
    artifact_file: Option<String>,
    #[serde(default)]
    default_configuration: Option<String>,
    #[serde(default)]
    configurations: Vec<ConfigurationManifest>,
}

#[derive(Debug, Clone)]
struct ResolvedConfiguration {
    slug: String,
    label: Option<String>,
    version_command: Vec<String>,
    build_command: Vec<String>,
    run_command: Vec<String>,
    artifact_file: Option<String>,
}

struct SuiteOptions {
    language_filter: Option<String>,
    configuration_filter: Option<String>,
    benchmark_filter: Option<String>,
    profile: Profile,
    runs: usize,
    iterations: usize,
    sandbox_mode: SandboxMode,
    adversarial: bool,
    allow_untrusted_host: bool,
    output_path: Option<PathBuf>,
    root_directory: Option<PathBuf>,
}

fn resolve_configurations(
    manifest: &LanguageManifest,
    configuration_filter: Option<&str>,
) -> Result<Vec<ResolvedConfiguration>, String> {
    if manifest.configurations.is_empty() {
        let default_configuration = ResolvedConfiguration {
            slug: "default".to_string(),
            label: None,
            version_command: manifest.version_command.clone(),
            build_command: manifest.build_command.clone(),
            run_command: manifest.run_command.clone(),
            artifact_file: manifest.artifact_file.clone(),
        };
        return match configuration_filter {
            None | Some("default") => Ok(vec![default_configuration]),
            Some(_) => Ok(Vec::new()),
        };
    }

    let mut seen_slugs = BTreeSet::new();
    let mut resolved = Vec::with_capacity(manifest.configurations.len());
    for entry in &manifest.configurations {
        if entry.slug.trim().is_empty() {
            return Err(format!(
                "language \"{}\" has a configuration with an empty slug",
                manifest.slug
            ));
        }
        if entry.label.trim().is_empty() {
            return Err(format!(
                "language \"{}\" configuration \"{}\" has an empty label",
                manifest.slug, entry.slug
            ));
        }
        if !seen_slugs.insert(entry.slug.clone()) {
            return Err(format!(
                "language \"{}\" has duplicate configuration slug \"{}\"",
                manifest.slug, entry.slug
            ));
        }
        if entry.tags.iter().any(|tag| tag.trim().is_empty()) {
            return Err(format!(
                "language \"{}\" configuration \"{}\" contains an empty tag",
                manifest.slug, entry.slug
            ));
        }
        let version_command = entry
            .version_command
            .clone()
            .unwrap_or_else(|| manifest.version_command.clone());
        let build_command = entry
            .build_command
            .clone()
            .unwrap_or_else(|| manifest.build_command.clone());
        let run_command = entry
            .run_command
            .clone()
            .unwrap_or_else(|| manifest.run_command.clone());
        if run_command.is_empty() {
            return Err(format!(
                "language \"{}\" configuration \"{}\" has an empty runCommand",
                manifest.slug, entry.slug
            ));
        }
        let artifact_file = entry
            .artifact_file
            .clone()
            .or_else(|| manifest.artifact_file.clone());
        resolved.push(ResolvedConfiguration {
            slug: entry.slug.clone(),
            label: Some(entry.label.clone()),
            version_command,
            build_command,
            run_command,
            artifact_file,
        });
    }

    if let Some(default_slug) = manifest.default_configuration.as_deref()
        && !seen_slugs.contains(default_slug)
    {
        return Err(format!(
            "language \"{}\" defaultConfiguration \"{default_slug}\" is not declared in configurations",
            manifest.slug
        ));
    }

    let Some(requested) = configuration_filter else {
        return Ok(resolved);
    };

    let exact_matches: Vec<ResolvedConfiguration> = resolved
        .iter()
        .filter(|configuration| configuration.slug == requested)
        .cloned()
        .collect();
    if !exact_matches.is_empty() {
        return Ok(exact_matches);
    }

    if requested == "default"
        && let Some(default_slug) = manifest.default_configuration.as_deref()
    {
        return Ok(resolved
            .into_iter()
            .filter(|configuration| configuration.slug == default_slug)
            .collect());
    }

    Ok(Vec::new())
}

struct BenchmarkPaths {
    benchmark_directory: PathBuf,
    source_path: PathBuf,
    pure_code_path: Option<PathBuf>,
}

fn resolve_benchmark_paths(
    root_directory: &Path,
    manifest: &LanguageManifest,
    benchmark: &str,
) -> BenchmarkPaths {
    let language_root = root_directory.join("base").join(&manifest.slug);
    let nested = language_root.join("benchmarks").join(benchmark);
    let benchmark_directory = if nested.exists() {
        nested
    } else {
        language_root.join(benchmark)
    };
    let test_entry_path = manifest
        .test_entry
        .as_deref()
        .map(|file| benchmark_directory.join(file));
    let code_entry_path = manifest
        .code_entry
        .as_deref()
        .map(|file| benchmark_directory.join(file));
    let legacy_entry_path = benchmark_directory.join(&manifest.entry);

    let source_path = match test_entry_path {
        Some(path) if path.exists() => path,
        _ => legacy_entry_path,
    };
    let pure_code_path = code_entry_path.filter(|path| path.exists());

    BenchmarkPaths {
        benchmark_directory,
        source_path,
        pure_code_path,
    }
}

fn is_numbered_benchmark_directory(name: &str) -> bool {
    let bytes = name.as_bytes();
    bytes.len() > 3
        && bytes[0].is_ascii_digit()
        && bytes[1].is_ascii_digit()
        && bytes[2] == b'-'
}

fn matches_benchmark_filter(filter: Option<&str>, benchmark: &str) -> bool {
    let Some(raw) = filter else {
        return true;
    };
    raw.split(',')
        .map(str::trim)
        .filter(|entry| !entry.is_empty())
        .any(|entry| entry == benchmark)
}

fn discover_benchmarks_for_language(
    root_directory: &Path,
    manifest: &LanguageManifest,
    benchmark_filter: Option<&str>,
) -> Vec<String> {
    let candidates: Vec<String> = if manifest.domain_pack.is_none() {
        BENCHMARKS.iter().map(|entry| (*entry).to_string()).collect()
    } else {
        let benchmarks_directory = root_directory
            .join("base")
            .join(&manifest.slug)
            .join("benchmarks");
        let mut discovered: Vec<String> = match fs::read_dir(&benchmarks_directory) {
            Ok(entries) => entries
                .filter_map(Result::ok)
                .filter(|entry| entry.path().is_dir())
                .filter_map(|entry| entry.file_name().into_string().ok())
                .filter(|name| is_numbered_benchmark_directory(name))
                .collect(),
            Err(_) => Vec::new(),
        };
        discovered.sort();
        discovered
    };

    candidates
        .into_iter()
        .filter(|benchmark| matches_benchmark_filter(benchmark_filter, benchmark))
        .collect()
}

fn is_word_byte(byte: u8) -> bool {
    byte.is_ascii_alphanumeric() || byte == b'_'
}

fn contains_word(haystack: &str, word: &str) -> bool {
    if word.is_empty() {
        return false;
    }
    let bytes = haystack.as_bytes();
    let mut offset = 0usize;
    while let Some(found) = haystack[offset..].find(word) {
        let start = offset + found;
        let end = start + word.len();
        let left_boundary = start == 0 || !is_word_byte(bytes[start - 1]);
        let right_boundary = end == bytes.len() || !is_word_byte(bytes[end]);
        if left_boundary && right_boundary {
            return true;
        }
        offset = start + 1;
        while offset < haystack.len() && !haystack.is_char_boundary(offset) {
            offset += 1;
        }
    }
    false
}

fn find_labeled_numbers(text: &str, label: &str) -> Vec<u64> {
    let mut numbers = Vec::new();
    let mut offset = 0usize;
    while let Some(found) = text[offset..].find(label) {
        let after = offset + found + label.len();
        let trimmed = text[after..].trim_start();
        let digit_count = trimmed
            .bytes()
            .take_while(|byte| byte.is_ascii_digit())
            .count();
        if digit_count > 0
            && let Ok(parsed) = trimmed[..digit_count].parse::<u64>()
        {
            numbers.push(parsed);
        }
        offset = after;
    }
    numbers
}

fn has_positive_count_before_word(text: &str, word: &str) -> bool {
    if word.is_empty() {
        return false;
    }
    let bytes = text.as_bytes();
    let mut offset = 0usize;
    while let Some(found) = text[offset..].find(word) {
        let start = offset + found;
        let end = start + word.len();
        let left_boundary = start == 0 || !is_word_byte(bytes[start - 1]);
        let right_boundary = end == bytes.len() || !is_word_byte(bytes[end]);
        if left_boundary && right_boundary {
            let prefix = text[..start].trim_end();
            let digit_count = prefix
                .bytes()
                .rev()
                .take_while(|byte| byte.is_ascii_digit())
                .count();
            if digit_count > 0 {
                let number_start = prefix.len() - digit_count;
                let number_left_boundary =
                    number_start == 0 || !is_word_byte(prefix.as_bytes()[number_start - 1]);
                if number_left_boundary
                    && let Ok(count) = prefix[number_start..].parse::<u64>()
                    && count > 0
                {
                    return true;
                }
            }
        }
        offset = start + 1;
        while offset < text.len() && !text.is_char_boundary(offset) {
            offset += 1;
        }
    }
    false
}

fn parse_acsl_proved_goals(text: &str) -> Vec<(u64, u64)> {
    let mut pairs = Vec::new();
    let label = "Proved goals:";
    let mut offset = 0usize;
    while let Some(found) = text[offset..].find(label) {
        let after = offset + found + label.len();
        let rest = text[after..].trim_start();
        let first_count = rest.bytes().take_while(|byte| byte.is_ascii_digit()).count();
        if first_count > 0
            && let Ok(proved) = rest[..first_count].parse::<u64>()
        {
            let after_first = rest[first_count..].trim_start();
            if let Some(after_slash) = after_first.strip_prefix('/') {
                let second_rest = after_slash.trim_start();
                let second_count = second_rest
                    .bytes()
                    .take_while(|byte| byte.is_ascii_digit())
                    .count();
                if second_count > 0
                    && let Ok(total) = second_rest[..second_count].parse::<u64>()
                {
                    pairs.push((proved, total));
                }
            }
        }
        offset = after;
    }
    pairs
}

fn validate_domain_pack_output(
    language_slug: &str,
    stdout: &str,
    stderr: &str,
) -> Result<(), String> {
    let combined = format!("{stdout}\n{stderr}");

    match language_slug {
        "maude" => {
            if combined.contains("result Bool: false") {
                return Err("Maude reported \"result Bool: false\"".to_string());
            }
            if combined.contains("Warning:") || combined.contains("Advisory:") {
                return Err("Maude emitted a Warning or Advisory diagnostic".to_string());
            }
            if !combined.contains("result Bool: true") {
                return Err("Maude output did not contain \"result Bool: true\"".to_string());
            }
            Ok(())
        }
        "nusmv" => {
            if combined.contains("is false") {
                return Err("NuSMV reported a falsified specification (\"is false\")".to_string());
            }
            if !combined.contains("is true") {
                return Err(
                    "NuSMV output did not confirm a true specification (\"is true\")".to_string(),
                );
            }
            Ok(())
        }
        "spin" | "promela" => {
            let counts = find_labeled_numbers(&combined, "errors:");
            if counts.is_empty() {
                return Err("SPIN output did not contain an \"errors: 0\" summary".to_string());
            }
            if let Some(&nonzero) = counts.iter().find(|&&count| count > 0) {
                return Err(format!("SPIN reported errors: {nonzero}"));
            }
            Ok(())
        }
        "why3" => {
            for failure_status in ["HighFailure", "Failure", "Timeout", "Unknown"] {
                if contains_word(&combined, failure_status) {
                    return Err(format!("Why3 proof reported {failure_status}"));
                }
            }
            if !contains_word(&combined, "Valid") {
                return Err("Why3 output did not report any Valid proof goal".to_string());
            }
            Ok(())
        }
        "acsl" => {
            for failure_status in ["Unknown", "Timeout", "Failed"] {
                if contains_word(&combined, failure_status) {
                    return Err(format!("ACSL/Frama-C proof reported {failure_status}"));
                }
            }
            let goal_summaries = parse_acsl_proved_goals(&combined);
            if !goal_summaries.is_empty() {
                for (proved, total) in goal_summaries {
                    if total == 0 || proved != total {
                        return Err(format!(
                            "ACSL/Frama-C proved only {proved} / {total} goals"
                        ));
                    }
                }
                return Ok(());
            }
            if !contains_word(&combined, "Valid") {
                return Err(
                    "ACSL/Frama-C output contained neither matching \"Proved goals: N / N\" nor \"Valid\""
                        .to_string(),
                );
            }
            Ok(())
        }
        "alloy" => {
            for line in combined.lines() {
                let lower = line.to_ascii_lowercase();
                if lower.contains("counterexample found")
                    && !lower.contains("no counterexample found")
                {
                    return Err("Alloy reported a counterexample".to_string());
                }
                if lower.contains("syntax error")
                    || lower.contains("type error")
                    || lower.contains("fatal error")
                {
                    return Err(format!("Alloy reported an error: {}", line.trim()));
                }
                if contains_word(&lower, "check") && contains_word(line, "SAT") {
                    return Err(format!(
                        "Alloy check failed with SAT (counterexample): {}",
                        line.trim()
                    ));
                }
                if contains_word(&lower, "run") && contains_word(line, "UNSAT") {
                    return Err(format!(
                        "Alloy run failed with UNSAT (no instance): {}",
                        line.trim()
                    ));
                }
                if contains_word(&lower, "check") && contains_word(&lower, "failed") {
                    return Err(format!("Alloy check failed: {}", line.trim()));
                }
            }
            Ok(())
        }
        "acl2" => {
            for marker in ["FAILED", "HARD ACL2 ERROR", "ACL2 Error", "**ABORT**"] {
                if combined.contains(marker) {
                    return Err(format!("ACL2 reported {marker}"));
                }
            }
            Ok(())
        }
        "smt-lib" => {
            if combined.contains("(error") {
                return Err("SMT-LIB solver reported an (error ...) diagnostic".to_string());
            }
            Ok(())
        }
        "tptp" => {
            for failure_status in ["GaveUp", "Timeout", "CounterSatisfiable"] {
                if combined.contains(failure_status) {
                    return Err(format!("TPTP prover reported {failure_status}"));
                }
            }
            if !combined.contains("% SZS status Theorem")
                && !combined.contains("% SZS status Unsatisfiable")
                && !combined.contains("% SZS status Satisfiable")
            {
                return Err(
                    "TPTP output did not contain a passing SZS status (Theorem, Unsatisfiable, or Satisfiable)"
                        .to_string(),
                );
            }
            Ok(())
        }
        "dafny" => {
            if has_positive_count_before_word(&combined, "error")
                || has_positive_count_before_word(&combined, "errors")
            {
                return Err("Dafny verifier reported one or more verification errors".to_string());
            }
            if !combined.contains("0 errors") {
                return Err("Dafny output did not confirm \"0 errors\"".to_string());
            }
            Ok(())
        }
        "tlaplus" => {
            if combined.contains("Error:") {
                return Err("TLC reported an Error diagnostic".to_string());
            }
            for line in combined.lines() {
                if let Some(invariant_position) = line.find("Invariant")
                    && line[invariant_position..].contains("is violated")
                {
                    return Err(format!("TLC reported invariant violation: {}", line.trim()));
                }
            }
            Ok(())
        }
        "quint" => {
            if has_positive_count_before_word(&combined, "failed")
                || combined.contains("failed after")
            {
                return Err("Quint reported one or more failed tests".to_string());
            }
            Ok(())
        }
        _ => Ok(()),
    }
}

fn expand_template(parts: &[String], variables: &HashMap<&str, String>) -> Vec<String> {
    parts
        .iter()
        .map(|part| {
            let mut output = String::with_capacity(part.len());
            let mut rest = part.as_str();
            while let Some(open) = rest.find('{') {
                output.push_str(&rest[..open]);
                let after_open = &rest[open + 1..];
                if let Some(close) = after_open.find('}') {
                    let key = &after_open[..close];
                    if !key.is_empty()
                        && key
                            .bytes()
                            .all(|byte| byte.is_ascii_alphanumeric() || byte == b'_')
                    {
                        if let Some(value) = variables.get(key) {
                            output.push_str(value);
                        }
                        rest = &after_open[close + 1..];
                        continue;
                    }
                }
                output.push('{');
                rest = after_open;
            }
            output.push_str(rest);
            output
        })
        .collect()
}

fn truncate_chars(text: &str, maximum_characters: usize) -> String {
    text.chars().take(maximum_characters).collect()
}

fn empty_result(
    language: &str,
    configuration: &str,
    configuration_label: Option<String>,
    benchmark: &str,
    status: ResultStatus,
    toolchain_version: Option<String>,
    error_message: Option<String>,
) -> CanonicalResult {
    CanonicalResult {
        language: language.to_string(),
        configuration: configuration.to_string(),
        configuration_label,
        benchmark: benchmark.to_string(),
        status,
        toolchain_version,
        build_microseconds: None,
        binary_bytes: None,
        median_microseconds: None,
        minimum_microseconds: None,
        maximum_microseconds: None,
        mean_microseconds: None,
        standard_deviation_microseconds: None,
        sample_microseconds: Vec::new(),
        compute_microseconds: None,
        peak_memory_kilobytes: None,
        source_lines: None,
        source_bytes: None,
        harness_lines: None,
        harness_bytes: None,
        source_hash: None,
        spec_hash: None,
        error_message,
    }
}

fn apply_source_metrics(
    result: &mut CanonicalResult,
    source_metrics: Option<&SourceMetrics>,
    code_metrics: Option<&SourceMetrics>,
) {
    let primary = code_metrics.or(source_metrics);
    result.source_lines = primary.map(|metrics| metrics.non_empty_lines);
    result.source_bytes = primary.map(|metrics| metrics.bytes);
    if code_metrics.is_some() {
        result.harness_lines = source_metrics.map(|metrics| metrics.non_empty_lines);
        result.harness_bytes = source_metrics.map(|metrics| metrics.bytes);
    }
}

struct RunContext<'a> {
    root_directory: &'a Path,
    fixtures: &'a GeneratedFixtures,
    options: &'a SuiteOptions,
}

fn run_benchmark_for_language(
    context: &RunContext<'_>,
    manifest: &LanguageManifest,
    configuration: &ResolvedConfiguration,
    toolchain_version: &str,
    benchmark: &str,
    cache: &mut ValidationCache,
) -> CanonicalResult {
    let root_directory = context.root_directory;
    let fixtures = context.fixtures;
    let options = context.options;
    let paths = resolve_benchmark_paths(root_directory, manifest, benchmark);
    if !paths.source_path.exists() {
        return empty_result(
            &manifest.slug,
            &configuration.slug,
            configuration.label.clone(),
            benchmark,
            ResultStatus::MissingImplementation,
            Some(toolchain_version.to_string()),
            Some(format!("Missing {}", paths.source_path.display())),
        );
    }

    let build_directory = root_directory
        .join("tmp")
        .join("build")
        .join(&manifest.slug)
        .join(benchmark)
        .join(&configuration.slug);
    if let Err(error) = fs::create_dir_all(&build_directory) {
        return empty_result(
            &manifest.slug,
            &configuration.slug,
            configuration.label.clone(),
            benchmark,
            ResultStatus::BuildError,
            Some(toolchain_version.to_string()),
            Some(format!("Failed to create build directory: {error}")),
        );
    }

    let artifact_name = configuration.artifact_file.as_deref().unwrap_or("program");
    let artifact_path = build_directory.join(artifact_name);

    let mut template_variables: HashMap<&str, String> = HashMap::new();
    let source_string = paths.source_path.to_string_lossy().into_owned();
    let code_string = paths
        .pure_code_path
        .as_ref()
        .map(|path| path.to_string_lossy().into_owned())
        .unwrap_or_else(|| source_string.clone());
    let benchmark_directory_string = paths.benchmark_directory.to_string_lossy().into_owned();
    let build_directory_string = build_directory.to_string_lossy().into_owned();
    let root_directory_string = root_directory.to_string_lossy().into_owned();

    template_variables.insert("source", source_string);
    template_variables.insert("code", code_string);
    template_variables.insert("benchmark", benchmark.to_string());
    template_variables.insert("configuration", configuration.slug.clone());
    template_variables.insert("benchDir", benchmark_directory_string.clone());
    template_variables.insert("benchmarkDirectory", benchmark_directory_string);
    template_variables.insert("buildDir", build_directory_string.clone());
    template_variables.insert("buildDirectory", build_directory_string);
    template_variables.insert("artifact", artifact_path.to_string_lossy().into_owned());
    template_variables.insert("rootDir", root_directory_string.clone());
    template_variables.insert("rootDirectory", root_directory_string);

    let mut unique_sources = BTreeSet::new();
    if let Some(code_path) = &paths.pure_code_path {
        unique_sources.insert(code_path.clone());
    }
    unique_sources.insert(paths.source_path.clone());
    for extra in &manifest.extra_files {
        let extra_path = paths.benchmark_directory.join(extra);
        if extra_path.exists() {
            unique_sources.insert(extra_path);
        }
    }
    let unique_source_list: Vec<PathBuf> = unique_sources.into_iter().collect();
    let source_metrics = measure_source(&unique_source_list);
    let code_metrics = paths
        .pure_code_path
        .as_ref()
        .map(|path| measure_source(std::slice::from_ref(path)));

    let source_hash = compute_source_hash(
        &unique_source_list,
        &configuration.build_command,
        &configuration.run_command,
    )
    .ok();
    let is_domain_pack = manifest.domain_pack.is_some();
    let spec_file = match manifest.domain_pack.as_deref() {
        Some(domain_pack) => root_directory
            .join("rule")
            .join(domain_pack)
            .join("specification.md"),
        None => root_directory
            .join("rule")
            .join(benchmark)
            .join("benchmark.json"),
    };
    let spec_hash = fs::read(&spec_file).ok().map(|bytes| sha256_bytes(&bytes));

    let make_failure = |status: ResultStatus,
                        build_microseconds: Option<u64>,
                        binary_bytes: Option<u64>,
                        message: String| {
        let mut result = empty_result(
            &manifest.slug,
            &configuration.slug,
            configuration.label.clone(),
            benchmark,
            status,
            Some(toolchain_version.to_string()),
            Some(message),
        );
        result.build_microseconds = build_microseconds;
        result.binary_bytes = binary_bytes;
        result.source_hash = source_hash.clone();
        result.spec_hash = spec_hash.clone();
        apply_source_metrics(&mut result, Some(&source_metrics), code_metrics.as_ref());
        result
    };

    let sandbox_scratch = build_directory.join("sandbox-scratch");
    let _ = fs::create_dir_all(&sandbox_scratch);
    let fixtures_directory = root_directory.join("tmp").join("fixtures");
    let language_directory = root_directory.join("base").join(&manifest.slug);
    let readable_directories = vec![
        paths.benchmark_directory.clone(),
        language_directory,
        fixtures_directory,
    ];

    let mut build_microseconds: u64 = 0;
    if !configuration.build_command.is_empty() {
        let command = expand_template(&configuration.build_command, &template_variables);
        let build_policy = SandboxPolicy::for_run(
            options.sandbox_mode,
            sandbox_scratch.clone(),
            vec![build_directory.clone()],
            readable_directories.clone(),
            None,
            Some(90_000),
        );
        match execute_command_with_sandbox(
            &command,
            Some(&paths.benchmark_directory),
            Some(90_000),
            true,
            &build_policy,
        ) {
            Ok(build_output) => {
                build_microseconds = build_output.wall_microseconds;
                if build_output.timed_out || build_output.sample.exit_code != 0 {
                    let snippet = truncate_chars(&build_output.stderr, 600);
                    return make_failure(
                        ResultStatus::BuildError,
                        Some(build_microseconds),
                        None,
                        format!(
                            "Build failed (exit {}): {snippet}",
                            build_output.sample.exit_code
                        ),
                    );
                }
            }
            Err(error) => {
                return make_failure(
                    ResultStatus::BuildError,
                    Some(0),
                    None,
                    format!("Build failed: {error}"),
                );
            }
        }
    }

    let binary_bytes = fs::metadata(&artifact_path).ok().map(|meta| meta.len());
    let base_run_command = expand_template(&configuration.run_command, &template_variables);
    let append_iterations =
        !is_domain_pack && options.iterations > 1 && paths.pure_code_path.is_some();
    let run_timeout_milliseconds: u64 = if is_domain_pack { 90_000 } else { 45_000 };

    let mut samples_microseconds: Vec<u64> = Vec::with_capacity(options.runs);
    let mut compute_samples: Vec<u64> = Vec::new();
    let mut peak_rss_kilobytes: Option<i64> = None;

    let mut execute_case = |arguments: &[String],
                            validator: &mut dyn FnMut(&str, &str) -> Result<(), String>,
                            record_timing: bool,
                            allow_loopback_port: Option<u16>|
     -> Result<(), (ResultStatus, String)> {
        let mut full_command = base_run_command.clone();
        full_command.extend_from_slice(arguments);
        if append_iterations {
            full_command.push("--iterations".to_string());
            full_command.push(options.iterations.to_string());
        }

        let run_policy = SandboxPolicy::for_run(
            options.sandbox_mode,
            sandbox_scratch.clone(),
            vec![build_directory.clone()],
            readable_directories.clone(),
            allow_loopback_port,
            Some(run_timeout_milliseconds),
        );
        let output = execute_command_with_sandbox(
            &full_command,
            Some(&paths.benchmark_directory),
            Some(run_timeout_milliseconds),
            true,
            &run_policy,
        )
        .map_err(|error| (ResultStatus::RuntimeError, error))?;

        if output.timed_out || output.sample.exit_code != 0 {
            let diagnostic = if !output.stderr.trim().is_empty() {
                &output.stderr
            } else {
                &output.stdout
            };
            let snippet = truncate_chars(diagnostic, 400);
            return Err((
                ResultStatus::RuntimeError,
                format!(
                    "Exit {} on args [{}]: {snippet}",
                    output.sample.exit_code,
                    arguments.join(" ")
                ),
            ));
        }

        validator(&output.stdout, &output.stderr)
            .map_err(|reason| (ResultStatus::OutputMismatch, reason))?;

        if record_timing {
            samples_microseconds.push(output.wall_microseconds);
            if let Some(compute_us) = extract_compute_microseconds(&output.stderr) {
                compute_samples.push(compute_us);
            }
            let rss = output.sample.peak_rss_kilobytes;
            peak_rss_kilobytes = Some(peak_rss_kilobytes.map_or(rss, |current| current.max(rss)));
        }
        Ok(())
    };

    let adversarial_seed = random_adversarial_seed();

    let outcome: Result<(), (ResultStatus, String)> = if is_domain_pack {
        (|| {
            if options.runs > 1 {
                execute_case(
                    &[],
                    &mut |stdout, stderr| {
                        validate_domain_pack_output(&manifest.slug, stdout, stderr)
                    },
                    false,
                    None,
                )?;
            }
            for _ in 0..options.runs {
                execute_case(
                    &[],
                    &mut |stdout, stderr| {
                        validate_domain_pack_output(&manifest.slug, stdout, stderr)
                    },
                    true,
                    None,
                )?;
            }
            Ok(())
        })()
    } else {
        let mut check_case = |arguments: &[String],
                              validator: &mut dyn FnMut(&str) -> Result<(), String>,
                              record_timing: bool,
                              allow_loopback_port: Option<u16>|
         -> Result<(), (ResultStatus, String)> {
            execute_case(
                arguments,
                &mut |stdout, _stderr| validator(stdout),
                record_timing,
                allow_loopback_port,
            )
        };
        match benchmark {
        "01-hello-world" => (|| {
            if options.runs > 1 {
                check_case(&[], &mut |stdout| validate_hello_world(stdout), false, None)?;
            }
            for _ in 0..options.runs {
                check_case(&[], &mut |stdout| validate_hello_world(stdout), true, None)?;
            }
            Ok(())
        })(),
        "02-prime-sieve" => (|| {
            for limit in [0usize, 1, 2, 10, 1_000] {
                check_case(
                    &[limit.to_string()],
                    &mut |stdout| validate_prime_sieve(limit, stdout),
                    false,
                    None,
                )?;
            }
            if options.adversarial {
                let unseen_limit = 20_000 + ((adversarial_seed as usize) % 75_000);
                check_case(
                    &[unseen_limit.to_string()],
                    &mut |stdout| validate_prime_sieve(unseen_limit, stdout),
                    false,
                    None,
                )?;
            }
            let target_limit = match options.profile {
                Profile::Bench => 1_000_000,
                Profile::Verify => 100_000,
            };
            for _ in 0..options.runs {
                check_case(
                    &[target_limit.to_string()],
                    &mut |stdout| validate_prime_sieve(target_limit, stdout),
                    true,
                    None,
                )?;
            }
            Ok(())
        })(),
        "03-binary-trees" => (|| {
            check_case(
                &["6".to_string()],
                &mut |stdout| validate_binary_trees(6, stdout),
                false,
                None,
            )?;
            if options.adversarial {
                check_case(
                    &["8".to_string()],
                    &mut |stdout| validate_binary_trees(8, stdout),
                    false,
                    None,
                )?;
            }
            let target_depth = match options.profile {
                Profile::Bench => 14,
                Profile::Verify => 10,
            };
            for _ in 0..options.runs {
                check_case(
                    &[target_depth.to_string()],
                    &mut |stdout| validate_binary_trees(target_depth, stdout),
                    true,
                    None,
                )?;
            }
            Ok(())
        })(),
        "04-word-frequency" => (|| {
            let empty_path = fixtures.word_empty_path.to_string_lossy().into_owned();
            check_case(
                &[empty_path, "5".to_string()],
                &mut |stdout| validate_word_frequency(&fixtures.word_empty_path, 5, stdout),
                false,
                None,
            )?;
            if options.adversarial {
                let unseen_path = sandbox_scratch.join(format!("adv-words-{adversarial_seed}.txt"));
                let unseen_top = 7 + ((adversarial_seed as usize) % 9);
                fs::write(&unseen_path, generate_word_corpus(4_000, adversarial_seed))
                    .map_err(|error| (ResultStatus::RuntimeError, error.to_string()))?;
                let unseen_argument = unseen_path.to_string_lossy().into_owned();
                check_case(
                    &[unseen_argument, unseen_top.to_string()],
                    &mut |stdout| validate_word_frequency(&unseen_path, unseen_top, stdout),
                    false,
                    None,
                )?;
            }
            let target_path = match options.profile {
                Profile::Bench => &fixtures.word_bench_path,
                Profile::Verify => &fixtures.word_verify_path,
            };
            let target_argument = target_path.to_string_lossy().into_owned();
            for _ in 0..options.runs {
                check_case(
                    &[target_argument.clone(), "10".to_string()],
                    &mut |stdout| validate_word_frequency(target_path, 10, stdout),
                    true,
                    None,
                )?;
            }
            Ok(())
        })(),
        "05-matrix-multiplication" => (|| {
            let small_argument = fixtures.matrix_small_path.to_string_lossy().into_owned();
            check_case(
                &[small_argument],
                &mut |stdout| {
                    validate_matrix_multiplication(&fixtures.matrix_small_path, stdout, cache)
                },
                false,
                None,
            )?;
            if options.adversarial {
                let unseen_path = sandbox_scratch.join(format!("adv-matrix-{adversarial_seed}.txt"));
                fs::write(&unseen_path, generate_matrix_file(24, adversarial_seed))
                    .map_err(|error| (ResultStatus::RuntimeError, error.to_string()))?;
                let unseen_argument = unseen_path.to_string_lossy().into_owned();
                check_case(
                    std::slice::from_ref(&unseen_argument),
                    &mut |stdout| validate_matrix_multiplication(&unseen_path, stdout, cache),
                    false,
                    None,
                )?;
            }
            let target_path = match options.profile {
                Profile::Bench => &fixtures.matrix_bench_path,
                Profile::Verify => &fixtures.matrix_verify_path,
            };
            let target_argument = target_path.to_string_lossy().into_owned();
            for _ in 0..options.runs {
                check_case(
                    std::slice::from_ref(&target_argument),
                    &mut |stdout| validate_matrix_multiplication(target_path, stdout, cache),
                    true,
                    None,
                )?;
            }
            Ok(())
        })(),
        "06-expression-evaluator" => (|| {
            let expressions_argument = fixtures.expressions_path.to_string_lossy().into_owned();
            if options.adversarial {
                let unseen_path = sandbox_scratch.join(format!("adv-expr-{adversarial_seed}.sexp"));
                fs::write(&unseen_path, generate_adversarial_expressions(adversarial_seed))
                    .map_err(|error| (ResultStatus::RuntimeError, error.to_string()))?;
                let unseen_argument = unseen_path.to_string_lossy().into_owned();
                check_case(
                    std::slice::from_ref(&unseen_argument),
                    &mut |stdout| validate_expression_evaluator(&unseen_path, stdout),
                    false,
                    None,
                )?;
            }
            if options.runs > 1 {
                check_case(
                    std::slice::from_ref(&expressions_argument),
                    &mut |stdout| {
                        validate_expression_evaluator(&fixtures.expressions_path, stdout)
                    },
                    false,
                    None,
                )?;
            }
            for _ in 0..options.runs {
                check_case(
                    std::slice::from_ref(&expressions_argument),
                    &mut |stdout| {
                        validate_expression_evaluator(&fixtures.expressions_path, stdout)
                    },
                    true,
                    None,
                )?;
            }
            Ok(())
        })(),
        "07-concurrent-tasks" => (|| {
            let concurrency = 4usize;
            if options.adversarial {
                let unseen_specifications = generate_jobs(8, adversarial_seed);
                let unseen_jobs_path = sandbox_scratch.join(format!("adv-jobs-{adversarial_seed}.txt"));
                fs::write(&unseen_jobs_path, format_jobs_file(&unseen_specifications))
                    .map_err(|error| (ResultStatus::RuntimeError, error.to_string()))?;
                let unseen_server = JobServer::start(&unseen_specifications)
                    .map_err(|error| (ResultStatus::RuntimeError, error))?;
                let unseen_url = unseen_server.base_url();
                let unseen_port = unseen_server.port();
                let unseen_argument = unseen_jobs_path.to_string_lossy().into_owned();
                check_case(
                    &[unseen_url, unseen_argument, concurrency.to_string()],
                    &mut |stdout| {
                        validate_concurrent_tasks(
                            &unseen_specifications,
                            concurrency,
                            stdout,
                            &unseen_server.metrics(),
                        )
                    },
                    false,
                    Some(unseen_port),
                )?;
            }
            let (specifications, jobs_path) = match options.profile {
                Profile::Bench => (
                    &fixtures.jobs_bench_specifications,
                    &fixtures.jobs_bench_path,
                ),
                Profile::Verify => (
                    &fixtures.jobs_verify_specifications,
                    &fixtures.jobs_verify_path,
                ),
            };
            let job_server =
                JobServer::start(specifications).map_err(|error| (ResultStatus::RuntimeError, error))?;
            let base_url = job_server.base_url();
            let server_port = job_server.port();
            let jobs_argument = jobs_path.to_string_lossy().into_owned();
            let total_runs = if options.runs > 1 { options.runs + 1 } else { options.runs };
            for run_index in 0..total_runs {
                let record_timing = options.runs <= 1 || run_index > 0;
                job_server.reset_metrics();
                check_case(
                    &[
                        base_url.clone(),
                        jobs_argument.clone(),
                        concurrency.to_string(),
                    ],
                    &mut |stdout| {
                        validate_concurrent_tasks(
                            specifications,
                            concurrency,
                            stdout,
                            &job_server.metrics(),
                        )
                    },
                    record_timing,
                    Some(server_port),
                )?;
            }
            Ok(())
        })(),
        "08-image-processing" => (|| {
            if options.adversarial {
                let unseen_input = sandbox_scratch.join(format!("adv-scene-{adversarial_seed}.ppm"));
                let unseen_output = build_directory.join("adv-output.pgm");
                fs::write(
                    &unseen_input,
                    generate_adversarial_ppm_scene(40, 40, adversarial_seed),
                )
                .map_err(|error| (ResultStatus::RuntimeError, error.to_string()))?;
                let unseen_arguments = [
                    unseen_input.to_string_lossy().into_owned(),
                    unseen_output.to_string_lossy().into_owned(),
                    "28".to_string(),
                    "28".to_string(),
                    "2".to_string(),
                ];
                check_case(
                    &unseen_arguments,
                    &mut |stdout| {
                        validate_image_processing(
                            &unseen_input,
                            &unseen_output,
                            28,
                            28,
                            stdout,
                            cache,
                        )
                    },
                    false,
                    None,
                )?;
            }
            let (input_path, output_width, output_height) = match options.profile {
                Profile::Bench => (&fixtures.image_bench_path, 128usize, 128usize),
                Profile::Verify => (&fixtures.image_verify_path, 48usize, 48usize),
            };
            let output_pgm = build_directory.join("output.pgm");
            let arguments = [
                input_path.to_string_lossy().into_owned(),
                output_pgm.to_string_lossy().into_owned(),
                output_width.to_string(),
                output_height.to_string(),
                "2".to_string(),
            ];
            let total_runs = if options.runs > 1 { options.runs + 1 } else { options.runs };
            for run_index in 0..total_runs {
                let record_timing = options.runs <= 1 || run_index > 0;
                check_case(
                    &arguments,
                    &mut |stdout| {
                        validate_image_processing(
                            input_path,
                            &output_pgm,
                            output_width,
                            output_height,
                            stdout,
                            cache,
                        )
                    },
                    record_timing,
                    None,
                )?;
            }
            Ok(())
        })(),
        other => Err((
            ResultStatus::RuntimeError,
            format!("Unknown benchmark \"{other}\""),
        )),
        }
    };

    // Post-run tamper check: ensure benchmark sources were never mutated during execution.
    if let Some(before_hash) = source_hash.as_deref() {
        let after_hash = compute_source_hash(
            &unique_source_list,
            &configuration.build_command,
            &configuration.run_command,
        )
        .ok();
        if after_hash.as_deref() != Some(before_hash) {
            return make_failure(
                ResultStatus::RuntimeError,
                Some(build_microseconds),
                binary_bytes,
                "Tamper detected: benchmark source files changed during execution".to_string(),
            );
        }
    }

    if let Err((status, message)) = outcome {
        return make_failure(status, Some(build_microseconds), binary_bytes, message);
    }

    let summary = summarize_timings(&samples_microseconds);
    compute_samples.sort_unstable();
    let compute_microseconds = (!compute_samples.is_empty())
        .then(|| compute_samples[compute_samples.len() / 2]);

    let mut result = empty_result(
        &manifest.slug,
        &configuration.slug,
        configuration.label.clone(),
        benchmark,
        ResultStatus::Pass,
        Some(toolchain_version.to_string()),
        None,
    );
    result.build_microseconds = Some(build_microseconds);
    result.binary_bytes = binary_bytes;
    result.median_microseconds = Some(summary.median_microseconds);
    result.minimum_microseconds = Some(summary.minimum_microseconds);
    result.maximum_microseconds = Some(summary.maximum_microseconds);
    result.mean_microseconds = Some(summary.mean_microseconds);
    result.standard_deviation_microseconds = Some(summary.standard_deviation_microseconds);
    result.sample_microseconds = summary.sample_microseconds;
    result.compute_microseconds = compute_microseconds;
    result.peak_memory_kilobytes = peak_rss_kilobytes;
    result.source_hash = source_hash;
    result.spec_hash = spec_hash;
    apply_source_metrics(&mut result, Some(&source_metrics), code_metrics.as_ref());
    result
}

fn find_root_directory(override_directory: Option<&Path>) -> Result<PathBuf, String> {
    if let Some(directory) = override_directory {
        return Ok(directory.to_path_buf());
    }
    if let Ok(current) = std::env::current_dir()
        && current.join("base").is_dir()
    {
        return Ok(current);
    }
    if let Ok(executable) = std::env::current_exe() {
        for ancestor in executable.ancestors() {
            if ancestor.join("base").is_dir() && ancestor.join("rule").is_dir() {
                return Ok(ancestor.to_path_buf());
            }
        }
    }
    Err("Could not locate codework root directory containing base/".to_string())
}

fn parse_suite_options(
    arguments: &[String],
    default_profile: Profile,
    default_runs: usize,
) -> Result<SuiteOptions, String> {
    let default_sandbox = match default_profile {
        Profile::Verify => SandboxMode::Strict,
        Profile::Bench => SandboxMode::Kernel,
    };
    let mut options = SuiteOptions {
        language_filter: None,
        configuration_filter: None,
        benchmark_filter: None,
        profile: default_profile,
        runs: default_runs,
        iterations: 1,
        sandbox_mode: default_sandbox,
        adversarial: default_profile == Profile::Verify,
        allow_untrusted_host: false,
        output_path: None,
        root_directory: None,
    };

    let mut index = 0;
    while index < arguments.len() {
        let argument = arguments[index].as_str();
        let next_value = |position: &mut usize, flag: &str| -> Result<String, String> {
            *position += 1;
            arguments
                .get(*position)
                .cloned()
                .ok_or_else(|| format!("missing value for {flag}"))
        };
        match argument {
            "--language" => options.language_filter = Some(next_value(&mut index, argument)?),
            "--configuration" => {
                options.configuration_filter = Some(next_value(&mut index, argument)?);
            }
            "--benchmark" | "--benchmarks" => {
                options.benchmark_filter = Some(next_value(&mut index, argument)?);
            }
            "--profile" => {
                let value = next_value(&mut index, argument)?;
                options.profile = match value.as_str() {
                    "verify" => Profile::Verify,
                    "bench" => Profile::Bench,
                    other => {
                        return Err(format!(
                            "invalid --profile \"{other}\" (expected verify or bench)"
                        ));
                    }
                };
            }
            "--runs" => {
                let value = next_value(&mut index, argument)?;
                options.runs = value
                    .parse::<usize>()
                    .map_err(|_| format!("invalid --runs \"{value}\""))?
                    .max(1);
            }
            "--iterations" => {
                let value = next_value(&mut index, argument)?;
                options.iterations = value
                    .parse::<usize>()
                    .map_err(|_| format!("invalid --iterations \"{value}\""))?
                    .max(1);
            }
            "--sandbox" => {
                let value = next_value(&mut index, argument)?;
                options.sandbox_mode = SandboxMode::parse(&value)?;
            }
            "--adversarial" => {
                options.adversarial = true;
            }
            "--no-adversarial" => {
                options.adversarial = false;
            }
            "--allow-untrusted-host" => {
                options.allow_untrusted_host = true;
            }
            "--output" => {
                options.output_path = Some(PathBuf::from(next_value(&mut index, argument)?));
            }
            "--directory" => {
                options.root_directory = Some(PathBuf::from(next_value(&mut index, argument)?));
            }
            other => return Err(format!("unknown option \"{other}\"")),
        }
        index += 1;
    }

    Ok(options)
}

fn run_suite(options: SuiteOptions) -> ExitCode {
    let root_directory = match find_root_directory(options.root_directory.as_deref()) {
        Ok(directory) => directory,
        Err(error) => {
            eprintln!("codework-runner: {error}");
            return ExitCode::from(1);
        }
    };
    let fixtures = match ensure_fixtures(&root_directory) {
        Ok(generated) => generated,
        Err(error) => {
            eprintln!("codework-runner: {error}");
            return ExitCode::from(1);
        }
    };

    let base_directory = root_directory.join("base");
    let mut languages: Vec<String> = match fs::read_dir(&base_directory) {
        Ok(entries) => entries
            .filter_map(Result::ok)
            .filter_map(|entry| entry.file_name().into_string().ok())
            .filter(|name| base_directory.join(name).join("language.json").exists())
            .filter(|name| {
                options
                    .language_filter
                    .as_deref()
                    .is_none_or(|filter| filter == name)
            })
            .collect(),
        Err(error) => {
            eprintln!(
                "codework-runner: failed to read {}: {error}",
                base_directory.display()
            );
            return ExitCode::from(1);
        }
    };
    languages.sort();

    let mut results: Vec<CanonicalResult> = Vec::new();
    let mut cache = ValidationCache::default();
    let mut passed = 0usize;
    let mut failures = 0usize;
    let mut missing_toolchains = 0usize;

    for language in &languages {
        if let Err(reason) =
            check_host_language_trust(&root_directory, language, options.allow_untrusted_host)
        {
            eprintln!("codework-runner: {reason}");
            failures += 1;
            continue;
        }
        let manifest_path = base_directory.join(language).join("language.json");
        let manifest_text = match fs::read_to_string(&manifest_path) {
            Ok(text) => text,
            Err(error) => {
                eprintln!(
                    "codework-runner: failed to read {}: {error}",
                    manifest_path.display()
                );
                failures += 1;
                continue;
            }
        };
        let manifest: LanguageManifest = match serde_json::from_str(&manifest_text) {
            Ok(parsed) => parsed,
            Err(error) => {
                eprintln!(
                    "codework-runner: invalid manifest {}: {error}",
                    manifest_path.display()
                );
                failures += 1;
                continue;
            }
        };

        let selected_benchmarks = discover_benchmarks_for_language(
            &root_directory,
            &manifest,
            options.benchmark_filter.as_deref(),
        );

        let configurations =
            match resolve_configurations(&manifest, options.configuration_filter.as_deref()) {
                Ok(list) => list,
                Err(error) => {
                    eprintln!("codework-runner: invalid manifest {}: {error}", manifest_path.display());
                    failures += 1;
                    continue;
                }
            };

        if configurations.is_empty() {
            if options.language_filter.is_some()
                && let Some(requested) = options.configuration_filter.as_deref()
            {
                eprintln!(
                    "codework-runner: unknown configuration \"{requested}\" for language \"{language}\""
                );
                failures += 1;
            }
            continue;
        }

        for configuration in &configurations {
            let Some(toolchain_version) =
                probe_toolchain(&configuration.version_command, manifest.probe_allow_nonzero)
            else {
                missing_toolchains += 1;
                if configuration.slug == "default" {
                    println!(
                        "[{language}] toolchain_missing ({})",
                        configuration.version_command.join(" ")
                    );
                } else {
                    println!(
                        "[{language}/{}] toolchain_missing ({})",
                        configuration.slug,
                        configuration.version_command.join(" ")
                    );
                }
                for benchmark in &selected_benchmarks {
                    let paths = resolve_benchmark_paths(&root_directory, &manifest, benchmark);
                    let status = if paths.source_path.exists() {
                        ResultStatus::ToolchainMissing
                    } else {
                        ResultStatus::MissingImplementation
                    };
                    let mut result = empty_result(
                        language,
                        &configuration.slug,
                        configuration.label.clone(),
                        benchmark,
                        status,
                        None,
                        None,
                    );
                    let source_metrics = paths
                        .source_path
                        .exists()
                        .then(|| measure_source(std::slice::from_ref(&paths.source_path)));
                    let code_metrics = paths
                        .pure_code_path
                        .as_ref()
                        .map(|path| measure_source(std::slice::from_ref(path)));
                    apply_source_metrics(&mut result, source_metrics.as_ref(), code_metrics.as_ref());
                    results.push(result);
                }
                continue;
            };

            if let Some(label) = &configuration.label {
                println!(
                    "\n=== {} [{} / {label}] ({toolchain_version}) ===",
                    manifest.name, configuration.slug
                );
            } else {
                println!("\n=== {} ({toolchain_version}) ===", manifest.name);
            }
            let context = RunContext {
                root_directory: &root_directory,
                fixtures: &fixtures,
                options: &options,
            };
            for benchmark in &selected_benchmarks {
                let result = run_benchmark_for_language(
                    &context,
                    &manifest,
                    configuration,
                    &toolchain_version,
                    benchmark,
                    &mut cache,
                );
                if result.status == ResultStatus::Pass {
                    passed += 1;
                    let median_ms = (result.median_microseconds.unwrap_or(0) as f64) / 1_000.0;
                    let build_text = match result.build_microseconds.filter(|&value| value > 0) {
                        Some(build_us) => format!("build {:.2}ms", (build_us as f64) / 1_000.0),
                        None => "no-build".to_string(),
                    };
                    let rss_text = match result.peak_memory_kilobytes {
                        Some(rss) => format!("{rss}KB"),
                        None => "-".to_string(),
                    };
                    let lines = result.source_lines.unwrap_or(0);
                    println!(
                        "  PASS  {benchmark:<26} {median_ms:>7.3}ms  {build_text:<14} rss {rss_text:>8}  lines {lines:>4}"
                    );
                } else {
                    failures += 1;
                    let detail = result.error_message.as_deref().unwrap_or("failed");
                    println!("  FAIL  {benchmark:<26} {detail}");
                }
                results.push(result);
            }
        }
    }

    println!(
        "\nSummary: {passed} passed, {failures} failed, {missing_toolchains} toolchain(s) not installed locally"
    );

    if let Some(output_path) = &options.output_path {
        let canonical_report = build_canonical_report(
            options.profile.as_str(),
            options.runs,
            options.iterations,
            results,
        );
        if let Err(error) = write_canonical_report(output_path, &canonical_report) {
            eprintln!("codework-runner: {error}");
            return ExitCode::from(1);
        }
        println!("Report written: {}", output_path.display());
    }

    if failures > 0 {
        ExitCode::from(1)
    } else {
        ExitCode::SUCCESS
    }
}

fn print_usage() {
    eprintln!(
        "usage:\n  \
         test verify           [--language <slug>] [--configuration <slug>] [--benchmark <id>] [--iterations <k>] [--sandbox strict|kernel|off] [--adversarial|--no-adversarial] [--allow-untrusted-host] [--output <json>]\n  \
         test bench            [--language <slug>] [--configuration <slug>] [--benchmark <id>] [--runs <n>] [--profile verify|bench] [--iterations <k>] [--sandbox strict|kernel|off] [--adversarial] [--allow-untrusted-host] [--output <json>]\n  \
         test measure          [--runs <n>] [--warmup <n>] [--directory <dir>] [--output <json>] [--capture-stdout] -- <command> [arguments...]\n  \
         test sandbox-selftest [--sandbox strict|kernel] [--json]"
    );
}

fn main() -> ExitCode {
    let arguments: Vec<String> = std::env::args().skip(1).collect();
    let Some(first) = arguments.first().map(String::as_str) else {
        print_usage();
        return ExitCode::from(2);
    };

    match first {
        "verify" => match parse_suite_options(&arguments[1..], Profile::Verify, 1) {
            Ok(options) => run_suite(options),
            Err(error) => {
                eprintln!("codework-runner: {error}");
                ExitCode::from(2)
            }
        },
        "bench" => match parse_suite_options(&arguments[1..], Profile::Bench, 5) {
            Ok(options) => run_suite(options),
            Err(error) => {
                eprintln!("codework-runner: {error}");
                ExitCode::from(2)
            }
        },
        "measure" => run_measure_command(&arguments[1..]),
        "sandbox-selftest" => run_sandbox_selftest_command(&arguments[1..]),
        "--help" | "-h" => {
            print_usage();
            ExitCode::SUCCESS
        }
        other if other.starts_with('-') => run_measure_command(&arguments),
        other => {
            eprintln!("codework-runner: unknown subcommand \"{other}\"");
            print_usage();
            ExitCode::from(2)
        }
    }
}

#[cfg(test)]
mod tests {
    use super::*;
    use crate::measure::execute_command;
    use generate::{
        JobSpecification, Mulberry32, generate_jobs, generate_matrix_file, generate_ppm_scene,
        generate_word_corpus,
    };
    use report::{Sha256, generate_uuid_v4};
    use server::ServerMetrics;
    use std::io::{Read, Write};
    use std::net::TcpStream;
    use std::time::{SystemTime, UNIX_EPOCH};
    use validate::{
        expected_binary_trees, expected_expression_lines, expected_image_pixels,
        expected_matrix_summary, expected_prime_sieve, expected_word_frequency,
    };

    fn unique_temporary_directory(label: &str) -> PathBuf {
        let nanos = SystemTime::now()
            .duration_since(UNIX_EPOCH)
            .unwrap_or_default()
            .as_nanos();
        let directory = std::env::temp_dir().join(format!(
            "codework-runner-test-{label}-{}-{nanos}",
            std::process::id()
        ));
        fs::create_dir_all(&directory).expect("create temp test directory");
        directory
    }

    #[test]
    fn mulberry32_matches_exact_javascript_sequence() {
        let mut prng = Mulberry32::new(101);
        let expected = [
            0.135_647_859_657_183_3_f64,
            0.764_801_949_961_111_f64,
            0.540_608_309_442_177_4_f64,
        ];
        for expected_value in expected {
            let actual = prng.next_f64();
            assert_eq!(actual.to_bits(), expected_value.to_bits());
        }
    }

    #[test]
    fn sha256_matches_standard_test_vectors() {
        assert_eq!(
            sha256_bytes(b""),
            "e3b0c44298fc1c149afbf4c8996fb92427ae41e4649b934ca495991b7852b855"
        );
        assert_eq!(
            sha256_bytes(b"abc"),
            "ba7816bf8f01cfea414140de5dae2223b00361a396177a9cb410ff61f20015ad"
        );
        let mut incremental = Sha256::new();
        incremental.update(b"abcdefghbcdefghicdefghijdefghijkefghijklfghijklmghijklmnhijklmno");
        incremental.update(b"ijklmnopjklmnopqklmnopqrlmnopqrsmnopqrstnopqrstu");
        assert_eq!(
            incremental.finalize_hex(),
            "cf5b16a778af8380036ce59e7b0492370b249b11e8f07a51afac45037afee9d1"
        );
    }

    #[test]
    fn uuid_v4_has_valid_version_and_variant() {
        let first = generate_uuid_v4();
        let second = generate_uuid_v4();
        assert_eq!(first.len(), 36);
        assert_ne!(first, second);
        assert_eq!(&first[14..15], "4");
        assert!(matches!(&first[19..20], "8" | "9" | "a" | "b"));
    }

    #[test]
    fn compute_microseconds_extracts_stderr_marker() {
        assert_eq!(
            extract_compute_microseconds("info\nCODEWORK_COMPUTE_US=4821\ndone\n"),
            Some(4821)
        );
        assert_eq!(extract_compute_microseconds("no marker here"), None);
    }

    #[test]
    fn validators_accept_valid_and_reject_invalid_outputs() {
        let temporary = unique_temporary_directory("validators");

        // 01-hello-world
        assert!(validate_hello_world("Hello, world!\n").is_ok());
        assert!(validate_hello_world("Hello, world!\r\n").is_ok());
        assert!(validate_hello_world("hello world\n").is_err());

        // 02-prime-sieve
        assert_eq!(expected_prime_sieve(10), (4, 7, 17));
        assert!(validate_prime_sieve(10, "4 7 17\n").is_ok());
        assert!(validate_prime_sieve(10, "4 7 18\n").is_err());

        // 03-binary-trees
        let trees = expected_binary_trees(6);
        assert!(validate_binary_trees(6, &trees).is_ok());
        assert!(validate_binary_trees(6, &trees.replace("127", "128")).is_err());

        // 04-word-frequency
        let words_path = temporary.join("words.txt");
        fs::write(&words_path, generate_word_corpus(60, 101)).expect("write words");
        let expected_words = expected_word_frequency(&words_path, 5).expect("expected words");
        assert!(validate_word_frequency(&words_path, 5, &expected_words).is_ok());
        assert!(validate_word_frequency(&words_path, 5, "alpha 999999\ntotal 0 unique 0").is_err());

        // 05-matrix-multiplication
        let matrix_path = temporary.join("matrix.txt");
        fs::write(&matrix_path, generate_matrix_file(4, 303)).expect("write matrix");
        let summary = expected_matrix_summary(&matrix_path).expect("expected matrix");
        let valid_matrix_stdout = format!(
            "size {}\ntrace {:.6}\nsum {:.6}\ncorners {:.6} {:.6} {:.6}\n",
            summary.size,
            summary.trace,
            summary.sum,
            summary.corners[0],
            summary.corners[1],
            summary.corners[2]
        );
        let mut cache = ValidationCache::default();
        assert!(validate_matrix_multiplication(&matrix_path, &valid_matrix_stdout, &mut cache).is_ok());
        let bad_matrix_stdout = valid_matrix_stdout.replace("size 4", "size 5");
        assert!(validate_matrix_multiplication(&matrix_path, &bad_matrix_stdout, &mut cache).is_err());

        // 06-expression-evaluator
        let expressions_path = temporary.join("expressions.sexp");
        fs::write(
            &expressions_path,
            "# sample\n(+ 12 30)\n(/ 10 (- 5 5))\n(let x 5 (+ x 10))\n(+ 1 2 3)\n",
        )
        .expect("write expressions");
        let expected_expressions =
            expected_expression_lines(&expressions_path).expect("expected expressions");
        assert_eq!(
            expected_expressions,
            vec![
                "ok 42.000000",
                "error division_by_zero",
                "ok 15.000000",
                "error arity_mismatch",
            ]
        );
        let valid_expr_stdout = expected_expressions.join("\n");
        assert!(validate_expression_evaluator(&expressions_path, &valid_expr_stdout).is_ok());
        assert!(
            validate_expression_evaluator(
                &expressions_path,
                &valid_expr_stdout.replace("42.000000", "43.000000")
            )
            .is_err()
        );

        // 07-concurrent-tasks
        let specifications = generate_jobs(6, 606);
        let mut sorted = specifications.clone();
        sorted.sort_by(|left, right| left.id.cmp(&right.id));
        let mut lines = Vec::new();
        let mut ok_count = 0;
        let mut fail_count = 0;
        let mut checksum = 0;
        for specification in &sorted {
            if specification.delay_milliseconds > specification.timeout_milliseconds + 50 {
                lines.push(format!("{} timeout", specification.id));
                fail_count += 1;
            } else if specification.status != 200 {
                lines.push(format!("{} http_error {}", specification.id, specification.status));
                fail_count += 1;
            } else {
                lines.push(format!("{} ok {}", specification.id, specification.value));
                ok_count += 1;
                checksum += specification.value;
            }
        }
        lines.push(format!("completed {ok_count} failed {fail_count} checksum {checksum}"));
        let concurrent_stdout = lines.join("\n");
        let valid_metrics = ServerMetrics {
            total_requests: 6,
            maximum_in_flight: 3,
            hits_by_job: HashMap::new(),
        };
        assert!(validate_concurrent_tasks(&specifications, 4, &concurrent_stdout, &valid_metrics).is_ok());
        let serial_metrics = ServerMetrics {
            total_requests: 6,
            maximum_in_flight: 1,
            hits_by_job: HashMap::new(),
        };
        assert!(validate_concurrent_tasks(&specifications, 4, &concurrent_stdout, &serial_metrics).is_err());
        let overloaded_metrics = ServerMetrics {
            total_requests: 6,
            maximum_in_flight: 5,
            hits_by_job: HashMap::new(),
        };
        assert!(
            validate_concurrent_tasks(&specifications, 4, &concurrent_stdout, &overloaded_metrics)
                .is_err()
        );

        // 08-image-processing
        let input_ppm = temporary.join("scene.ppm");
        let output_pgm = temporary.join("output.pgm");
        fs::write(&input_ppm, generate_ppm_scene(16, 16)).expect("write ppm");
        let expected_pixels = expected_image_pixels(&input_ppm, 12, 12).expect("expected pixels");
        let mut pgm_bytes = b"P5\n12 12\n255\n".to_vec();
        // Offset pixel 0 by 1 (within allowed <= 1 tolerance).
        let mut tolerant_pixels = expected_pixels.clone();
        tolerant_pixels[0] = tolerant_pixels[0].saturating_add(1);
        pgm_bytes.extend_from_slice(&tolerant_pixels);
        fs::write(&output_pgm, &pgm_bytes).expect("write pgm");

        let minimum = *tolerant_pixels.iter().min().unwrap();
        let maximum = *tolerant_pixels.iter().max().unwrap();
        let sum: u64 = tolerant_pixels.iter().map(|&value| u64::from(value)).sum();
        let mean = (sum as f64) / (tolerant_pixels.len() as f64);
        let image_stdout = format!(
            "dimensions 12x12 min {minimum} max {maximum} mean {mean:.4} sum {sum}\n"
        );
        assert!(
            validate_image_processing(&input_ppm, &output_pgm, 12, 12, &image_stdout, &mut cache)
                .is_ok()
        );

        // Offset pixel 0 by 2 (must fail tolerance check).
        let mut bad_pgm = b"P5\n12 12\n255\n".to_vec();
        let mut bad_pixels = expected_pixels;
        bad_pixels[0] = if bad_pixels[0] <= 253 {
            bad_pixels[0] + 2
        } else {
            bad_pixels[0] - 2
        };
        bad_pgm.extend_from_slice(&bad_pixels);
        fs::write(&output_pgm, &bad_pgm).expect("write bad pgm");
        assert!(
            validate_image_processing(&input_ppm, &output_pgm, 12, 12, &image_stdout, &mut cache)
                .is_err()
        );

        let _ = fs::remove_dir_all(&temporary);
    }

    #[test]
    fn canonical_json_uses_exact_snake_case_keys() {
        let mut result = empty_result(
            "rust",
            "default",
            Some("Rust native".to_string()),
            "02-prime-sieve",
            ResultStatus::Pass,
            Some("rustc 1.86.0".to_string()),
            None,
        );
        result.build_microseconds = Some(97_300);
        result.binary_bytes = Some(412_000);
        result.median_microseconds = Some(3_369);
        result.minimum_microseconds = Some(3_300);
        result.maximum_microseconds = Some(3_450);
        result.mean_microseconds = Some(3_375);
        result.standard_deviation_microseconds = Some(45);
        result.sample_microseconds = vec![3_300, 3_369, 3_450];
        result.compute_microseconds = Some(2_900);
        result.peak_memory_kilobytes = Some(2_976);
        result.source_lines = Some(31);
        result.source_bytes = Some(740);
        result.harness_lines = Some(12);
        result.harness_bytes = Some(260);
        result.source_hash = Some(sha256_bytes(b"code"));
        result.spec_hash = Some(sha256_bytes(b"spec"));

        let canonical = build_canonical_report("bench", 5, 1, vec![result]);
        let value = serde_json::to_value(&canonical).expect("serialize canonical report");

        assert_eq!(value["schema_version"], 1);
        let machine = value["machine"].as_object().expect("machine object");
        for key in [
            "slug",
            "label",
            "processor",
            "architecture",
            "operating_system",
            "operating_system_version",
            "memory_gigabytes",
            "core_count",
        ] {
            assert!(machine.contains_key(key), "missing machine.{key}");
        }

        let suite_run = value["suite_run"].as_object().expect("suite_run object");
        for key in ["id", "profile", "runs", "iterations", "runner_version", "creation"] {
            assert!(suite_run.contains_key(key), "missing suite_run.{key}");
        }

        let entry = value["results"][0].as_object().expect("result object");
        assert_eq!(entry["configuration"], "default");
        assert_eq!(entry["configuration_label"], "Rust native");
        for key in [
            "language",
            "configuration",
            "configuration_label",
            "benchmark",
            "status",
            "toolchain_version",
            "build_microseconds",
            "binary_bytes",
            "median_microseconds",
            "minimum_microseconds",
            "maximum_microseconds",
            "mean_microseconds",
            "standard_deviation_microseconds",
            "sample_microseconds",
            "compute_microseconds",
            "peak_memory_kilobytes",
            "source_lines",
            "source_bytes",
            "harness_lines",
            "harness_bytes",
            "source_hash",
            "spec_hash",
            "error_message",
        ] {
            assert!(entry.contains_key(key), "missing results[0].{key}");
        }
    }

    #[test]
    fn local_job_server_serves_jobs_and_tracks_metrics() {
        let specifications = vec![
            JobSpecification {
                id: "job-001".to_string(),
                timeout_milliseconds: 500,
                delay_milliseconds: 10,
                status: 200,
                value: 42,
            },
            JobSpecification {
                id: "job-002".to_string(),
                timeout_milliseconds: 500,
                delay_milliseconds: 10,
                status: 500,
                value: 0,
            },
        ];
        let server = JobServer::start(&specifications).expect("start job server");
        let address = server.base_url().replace("http://", "");

        let request = |path: &str| -> String {
            let mut stream = TcpStream::connect(&address).expect("connect");
            let payload = format!("GET {path} HTTP/1.1\r\nHost: 127.0.0.1\r\nConnection: close\r\n\r\n");
            stream.write_all(payload.as_bytes()).expect("write request");
            let mut response = String::new();
            stream.read_to_string(&mut response).expect("read response");
            response
        };

        let ok_response = request("/job/job-001");
        assert!(ok_response.starts_with("HTTP/1.1 200 OK"));
        assert!(ok_response.ends_with("\r\n\r\n42\n"));

        let err_response = request("/job/job-002");
        assert!(err_response.starts_with("HTTP/1.1 500 Error"));
        assert!(err_response.ends_with("\r\n\r\nfailed\n"));

        let metrics = server.metrics();
        assert_eq!(metrics.total_requests, 2);
        assert_eq!(metrics.maximum_in_flight, 1);
        assert_eq!(metrics.hits_by_job.get("job-001"), Some(&1));
        assert_eq!(metrics.hits_by_job.get("job-002"), Some(&1));
    }

    #[test]
    fn all_repository_language_manifests_deserialize() {
        let base_directory = Path::new(env!("CARGO_MANIFEST_DIR"))
            .join("..")
            .join("..")
            .join("base");
        if !base_directory.is_dir() {
            return;
        }
        let mut parsed_count = 0usize;
        for entry in fs::read_dir(&base_directory).expect("read base/") {
            let path = entry.expect("dir entry").path().join("language.json");
            if path.exists() {
                let text = fs::read_to_string(&path).expect("read language.json");
                let manifest: LanguageManifest = serde_json::from_str(&text)
                    .unwrap_or_else(|error| panic!("failed to parse {}: {error}", path.display()));
                assert!(!manifest.slug.is_empty());
                assert!(!manifest.run_command.is_empty());
                let resolved = resolve_configurations(&manifest, None)
                    .unwrap_or_else(|error| panic!("invalid configurations in {}: {error}", path.display()));
                assert!(!resolved.is_empty());
                parsed_count += 1;
            }
        }
        assert!(parsed_count > 0, "expected at least one language.json");
    }

    #[test]
    fn multi_configuration_manifest_resolves_and_filters() {
        let single_json = r#"{
            "slug": "rust",
            "name": "Rust",
            "entry": "test.rs",
            "versionCommand": ["rustc", "--version"],
            "buildCommand": ["rustc", "-O", "{source}", "-o", "{artifact}"],
            "runCommand": ["{artifact}"]
        }"#;
        let single: LanguageManifest =
            serde_json::from_str(single_json).expect("deserialize single manifest");
        let single_all = resolve_configurations(&single, None).expect("resolve single");
        assert_eq!(single_all.len(), 1);
        assert_eq!(single_all[0].slug, "default");
        assert_eq!(single_all[0].label, None);
        assert_eq!(
            resolve_configurations(&single, Some("default"))
                .expect("filter default")
                .len(),
            1
        );
        assert!(
            resolve_configurations(&single, Some("jit"))
                .expect("filter non-matching")
                .is_empty()
        );

        let multi_json = r#"{
            "slug": "dart",
            "name": "Dart",
            "entry": "test.dart",
            "versionCommand": ["dart", "--version"],
            "buildCommand": ["dart", "compile", "exe", "{source}", "-o", "{artifact}"],
            "runCommand": ["{artifact}"],
            "defaultConfiguration": "aot",
            "configurations": [
                {
                    "slug": "aot",
                    "label": "AOT native",
                    "artifactFile": "program",
                    "tags": ["aot", "native"]
                },
                {
                    "slug": "jit",
                    "label": "Dart VM (JIT)",
                    "buildCommand": [],
                    "runCommand": ["dart", "run", "{source}"],
                    "tags": ["jit"]
                }
            ]
        }"#;
        let multi: LanguageManifest =
            serde_json::from_str(multi_json).expect("deserialize multi manifest");
        let multi_all = resolve_configurations(&multi, None).expect("resolve multi");
        assert_eq!(multi_all.len(), 2);
        assert_eq!(multi_all[0].slug, "aot");
        assert_eq!(multi_all[0].label.as_deref(), Some("AOT native"));
        assert_eq!(
            multi_all[0].build_command,
            vec!["dart", "compile", "exe", "{source}", "-o", "{artifact}"]
        );
        assert_eq!(multi_all[1].slug, "jit");
        assert!(multi_all[1].build_command.is_empty());
        assert_eq!(multi_all[1].run_command, vec!["dart", "run", "{source}"]);

        let filtered_jit =
            resolve_configurations(&multi, Some("jit")).expect("filter jit");
        assert_eq!(filtered_jit.len(), 1);
        assert_eq!(filtered_jit[0].slug, "jit");

        let filtered_default =
            resolve_configurations(&multi, Some("default")).expect("filter default alias");
        assert_eq!(filtered_default.len(), 1);
        assert_eq!(filtered_default[0].slug, "aot");

        let parsed = parse_suite_options(
            &[
                "--language".to_string(),
                "dart".to_string(),
                "--configuration".to_string(),
                "jit".to_string(),
            ],
            Profile::Bench,
            5,
        )
        .expect("parse suite options with --configuration");
        assert_eq!(parsed.language_filter.as_deref(), Some("dart"));
        assert_eq!(parsed.configuration_filter.as_deref(), Some("jit"));
    }

    #[cfg(unix)]
    #[test]
    fn measure_captures_output_and_enforces_timeout() {
        let output = execute_command(
            &["/bin/echo".to_string(), "Hello, world!".to_string()],
            None,
            Some(5_000),
            true,
        )
        .expect("execute echo");
        assert!(!output.timed_out);
        assert_eq!(output.sample.exit_code, 0);
        assert_eq!(output.stdout.trim(), "Hello, world!");

        let timed = execute_command(
            &["/bin/sleep".to_string(), "5".to_string()],
            None,
            Some(60),
            true,
        )
        .expect("execute sleep with timeout");
        assert!(timed.timed_out);
        assert_eq!(timed.sample.exit_code, -1);
    }

    #[test]
    fn expand_template_substitutes_known_variables() {
        let mut variables = HashMap::new();
        variables.insert("source", "/a/test.rs".to_string());
        variables.insert("artifact", "/b/program".to_string());
        let expanded = expand_template(
            &[
                "rustc".to_string(),
                "-O".to_string(),
                "{source}".to_string(),
                "-o".to_string(),
                "{artifact}".to_string(),
            ],
            &variables,
        );
        assert_eq!(expanded, vec!["rustc", "-O", "/a/test.rs", "-o", "/b/program"]);
    }

    #[test]
    fn generated_fixtures_match_existing_reference_files_byte_for_byte() {
        let fixtures_directory = Path::new(env!("CARGO_MANIFEST_DIR"))
            .join("..")
            .join("..")
            .join("tmp")
            .join("fixtures");
        if !fixtures_directory.is_dir() {
            return;
        }
        let check = |filename: &str, generated: Vec<u8>| {
            let path = fixtures_directory.join(filename);
            if path.exists() {
                let reference = fs::read(&path).expect("read reference fixture");
                assert_eq!(
                    sha256_bytes(&generated),
                    sha256_bytes(&reference),
                    "fixture mismatch for {filename} (generated {} bytes vs reference {} bytes)",
                    generated.len(),
                    reference.len()
                );
            }
        };
        check("words-verify.txt", generate_word_corpus(6_000, 101).into_bytes());
        check("words-bench.txt", generate_word_corpus(80_000, 202).into_bytes());
        check("matrix-16.txt", generate_matrix_file(16, 303).into_bytes());
        check("matrix-64.txt", generate_matrix_file(64, 404).into_bytes());
        check("matrix-128.txt", generate_matrix_file(128, 505).into_bytes());
        check("expressions.sexp", generate::EXPRESSIONS_CONTENT.as_bytes().to_vec());
        check("jobs-verify.txt", generate::format_jobs_file(&generate_jobs(12, 606)).into_bytes());
        check("jobs-bench.txt", generate::format_jobs_file(&generate_jobs(24, 707)).into_bytes());
        check("scene-64.ppm", generate_ppm_scene(64, 64));
        check("scene-256.ppm", generate_ppm_scene(256, 256));
    }

    #[test]
    fn toolchains_toml_is_valid() {
        let root_directory = Path::new(env!("CARGO_MANIFEST_DIR"))
            .join("..")
            .join("..");
        let base_directory = root_directory.join("base");
        let entries = toolchains::load_toolchains(&root_directory)
            .expect("parse base/toolchains.toml");
        toolchains::validate_toolchains(&entries, &base_directory)
            .expect("validate base/toolchains.toml");
    }

    #[cfg(unix)]
    #[test]
    fn sandbox_strict_blocks_all_red_team_breakout_probes() {
        let report = sandbox::run_sandbox_selftest(SandboxMode::Strict);
        let failures: Vec<String> = report
            .probes
            .iter()
            .filter(|probe| !probe.passed)
            .map(|probe| format!("{}: {}", probe.name, probe.detail))
            .collect();
        assert!(
            report.all_passed,
            "Sandbox self-test failures on {}:\n{}",
            report.platform,
            failures.join("\n")
        );
    }

    #[test]
    fn adversarial_unseen_fixtures_validate_cleanly() {
        let temporary = unique_temporary_directory("adversarial");
        let seed = 0x51a7_9b3d_u32;

        let expressions_path = temporary.join("adv.sexp");
        fs::write(&expressions_path, generate_adversarial_expressions(seed))
            .expect("write adversarial expressions");
        let expected_lines =
            expected_expression_lines(&expressions_path).expect("evaluate adversarial expressions");
        assert!(expected_lines.len() >= 18);
        assert!(
            validate_expression_evaluator(&expressions_path, &expected_lines.join("\n")).is_ok()
        );

        let scene_path = temporary.join("adv.ppm");
        let output_pgm = temporary.join("adv.pgm");
        fs::write(&scene_path, generate_adversarial_ppm_scene(32, 32, seed))
            .expect("write adversarial ppm");
        let pixels = expected_image_pixels(&scene_path, 20, 20).expect("expected pixels");
        let mut pgm = b"P5\n20 20\n255\n".to_vec();
        pgm.extend_from_slice(&pixels);
        fs::write(&output_pgm, &pgm).expect("write pgm");
        let minimum = *pixels.iter().min().unwrap();
        let maximum = *pixels.iter().max().unwrap();
        let sum: u64 = pixels.iter().map(|&value| u64::from(value)).sum();
        let mean = (sum as f64) / (pixels.len() as f64);
        let stdout = format!("dimensions 20x20 min {minimum} max {maximum} mean {mean:.4} sum {sum}\n");
        let mut cache = ValidationCache::default();
        assert!(
            validate_image_processing(&scene_path, &output_pgm, 20, 20, &stdout, &mut cache).is_ok()
        );

        let _ = fs::remove_dir_all(&temporary);
    }

    #[cfg(target_os = "macos")]
    #[test]
    fn macos_host_guard_blocks_unlisted_languages_by_default() {
        let root_directory = Path::new(env!("CARGO_MANIFEST_DIR"))
            .join("..")
            .join("..");
        assert!(check_host_language_trust(&root_directory, "rust", false).is_ok());
        assert!(check_host_language_trust(&root_directory, "sneaky-untrusted-lang", false).is_err());
        assert!(check_host_language_trust(&root_directory, "sneaky-untrusted-lang", true).is_ok());
    }

    #[test]
    fn domain_pack_benchmark_discovery_and_filtering() {
        let temporary = unique_temporary_directory("domain-pack-discovery");
        let benchmarks_root = temporary.join("base").join("maude").join("benchmarks");
        fs::create_dir_all(benchmarks_root.join("03-state-machine-invariant")).expect("mkdir 03");
        fs::create_dir_all(benchmarks_root.join("01-nat-commutativity")).expect("mkdir 01");
        fs::create_dir_all(benchmarks_root.join("02-sorted-insert")).expect("mkdir 02");
        fs::create_dir_all(benchmarks_root.join("notes")).expect("mkdir notes");
        fs::write(benchmarks_root.join("04-not-a-directory.txt"), "ignored").expect("write file");

        let domain_manifest: LanguageManifest = serde_json::from_str(
            r#"{
                "slug": "maude",
                "name": "Maude",
                "domainPack": "pack-formal",
                "probeAllowNonZero": true,
                "entry": "test.maude",
                "versionCommand": ["maude", "--version"],
                "runCommand": ["maude", "{source}"]
            }"#,
        )
        .expect("parse domain manifest");
        assert_eq!(domain_manifest.domain_pack.as_deref(), Some("pack-formal"));
        assert!(domain_manifest.probe_allow_nonzero);

        let discovered = discover_benchmarks_for_language(&temporary, &domain_manifest, None);
        assert_eq!(
            discovered,
            vec![
                "01-nat-commutativity",
                "02-sorted-insert",
                "03-state-machine-invariant",
            ]
        );

        let filtered_single = discover_benchmarks_for_language(
            &temporary,
            &domain_manifest,
            Some("02-sorted-insert"),
        );
        assert_eq!(filtered_single, vec!["02-sorted-insert"]);

        let filtered_multi = discover_benchmarks_for_language(
            &temporary,
            &domain_manifest,
            Some("03-state-machine-invariant,01-nat-commutativity,99-missing"),
        );
        assert_eq!(
            filtered_multi,
            vec!["01-nat-commutativity", "03-state-machine-invariant"]
        );

        let parsed_options = parse_suite_options(
            &[
                "--language".to_string(),
                "maude".to_string(),
                "--benchmarks".to_string(),
                "01-nat-commutativity,02-sorted-insert".to_string(),
            ],
            Profile::Verify,
            1,
        )
        .expect("parse --benchmarks");
        assert_eq!(
            parsed_options.benchmark_filter.as_deref(),
            Some("01-nat-commutativity,02-sorted-insert")
        );

        // Standard (non-domain-pack) manifest keeps exact 8 BENCHMARKS behavior.
        let standard_manifest: LanguageManifest = serde_json::from_str(
            r#"{
                "slug": "rust",
                "name": "Rust",
                "entry": "test.rs",
                "versionCommand": ["rustc", "--version"],
                "runCommand": ["{artifact}"]
            }"#,
        )
        .expect("parse standard manifest");
        assert_eq!(standard_manifest.domain_pack, None);
        assert!(!standard_manifest.probe_allow_nonzero);
        let standard_list = discover_benchmarks_for_language(&temporary, &standard_manifest, None);
        assert_eq!(standard_list.len(), BENCHMARKS.len());
        assert_eq!(standard_list[0], "01-hello-world");
        assert_eq!(standard_list[7], "08-image-processing");

        let _ = fs::remove_dir_all(&temporary);
    }

    #[cfg(unix)]
    #[test]
    fn probe_toolchain_honors_allow_nonzero_flag() {
        let nonzero_with_help = vec![
            "/bin/sh".to_string(),
            "-c".to_string(),
            "echo 'NuSMV 2.6.0' >&2; exit 1".to_string(),
        ];
        assert_eq!(probe_toolchain(&nonzero_with_help, false), None);
        assert_eq!(
            probe_toolchain(&nonzero_with_help, true).as_deref(),
            Some("NuSMV 2.6.0")
        );

        let nonzero_empty = vec![
            "/bin/sh".to_string(),
            "-c".to_string(),
            "exit 1".to_string(),
        ];
        assert_eq!(probe_toolchain(&nonzero_empty, true), None);

        let command_not_found = vec![
            "/bin/sh".to_string(),
            "-c".to_string(),
            "echo 'not found' >&2; exit 127".to_string(),
        ];
        assert_eq!(probe_toolchain(&command_not_found, true), None);
    }

    #[test]
    fn formal_verifier_output_validation_catches_silent_exit_zero_failures() {
        // Maude
        assert!(validate_domain_pack_output("maude", "reduce in TEST : ok .\nresult Bool: true\n", "").is_ok());
        assert!(validate_domain_pack_output("maude", "result Bool: false\n", "").is_err());
        assert!(validate_domain_pack_output("maude", "result Bool: true\n", "Warning: syntax error\n").is_err());
        assert!(validate_domain_pack_output("maude", "result Bool: true\n", "Advisory: could not locate file\n").is_err());
        assert!(validate_domain_pack_output("maude", "Bye.\n", "").is_err());

        // NuSMV
        assert!(validate_domain_pack_output("nusmv", "-- invariant (a = b) is true\n", "").is_ok());
        assert!(validate_domain_pack_output("nusmv", "-- invariant (a = b) is true\n-- invariant c is false\n", "").is_err());
        assert!(validate_domain_pack_output("nusmv", "NuSMV finished\n", "").is_err());

        // SPIN / Promela
        assert!(validate_domain_pack_output("spin", "State-vector 28 byte, depth reached 42, errors: 0\n", "").is_ok());
        assert!(validate_domain_pack_output("promela", "State-vector 28 byte, depth reached 42, errors: 0\n", "").is_ok());
        assert!(validate_domain_pack_output("spin", "pan:1: assertion violated\nState-vector 28 byte, errors: 1\n", "").is_err());
        assert!(validate_domain_pack_output("promela", "errors: 12\n", "").is_err());
        assert!(validate_domain_pack_output("promela", "done with no summary\n", "").is_err());

        // Why3
        assert!(validate_domain_pack_output("why3", "test.why Test g1 : Valid (0.01s)\n", "").is_ok());
        assert!(validate_domain_pack_output("why3", "test.why Test g1 : Valid\ntest.why Test g2 : Unknown (0.05s)\n", "").is_err());
        assert!(validate_domain_pack_output("why3", "test.why Test g1 : Timeout (5.00s)\n", "").is_err());
        assert!(validate_domain_pack_output("why3", "test.why Test g1 : Failure\n", "").is_err());
        assert!(validate_domain_pack_output("why3", "test.why Test g1 : HighFailure\n", "").is_err());
        assert!(validate_domain_pack_output("why3", "test.why Test g1 : Invalid\n", "").is_err());

        // ACSL / Frama-C WP
        assert!(validate_domain_pack_output("acsl", "[wp] Proved goals:    6 / 6\n  Qed: 6\n", "").is_ok());
        assert!(validate_domain_pack_output("acsl", "[wp] [Qed] Goal g1 : Valid\n", "").is_ok());
        assert!(validate_domain_pack_output("acsl", "[wp] Proved goals:    4 / 6\n", "").is_err());
        assert!(validate_domain_pack_output("acsl", "[wp] Proved goals:    0 / 0\n", "").is_err());
        assert!(validate_domain_pack_output("acsl", "[wp] [Alt-Ergo] Goal g1 : Unknown\n", "").is_err());
        assert!(validate_domain_pack_output("acsl", "[wp] [Alt-Ergo] Goal g1 : Timeout\n", "").is_err());
        assert!(validate_domain_pack_output("acsl", "[wp] [Alt-Ergo] Goal g1 : Failed\n", "").is_err());
        assert!(validate_domain_pack_output("acsl", "[wp] nothing proved\n", "").is_err());

        // Alloy
        assert!(validate_domain_pack_output("alloy", "00. check checkRightIdentity 0 UNSAT\n", "").is_ok());
        assert!(validate_domain_pack_output("alloy", "Executing \"Check c\"\n   No counterexample found.\n", "").is_ok());
        assert!(validate_domain_pack_output("alloy", "Executing \"Check c\"\n   Counterexample found.\n", "").is_err());
        assert!(validate_domain_pack_output("alloy", "00. check checkRightIdentity 0 SAT\n", "").is_err());
        assert!(validate_domain_pack_output("alloy", "00. run findModel 0 UNSAT\n", "").is_err());
        assert!(validate_domain_pack_output("alloy", "", "Syntax error in test.als\n").is_err());

        // ACL2
        assert!(validate_domain_pack_output("acl2", "Q.E.D.\nSummary\nForm: (DEFTHM ADD-COMM ...)\n", "").is_ok());
        assert!(validate_domain_pack_output("acl2", "******** FAILED ********\n", "").is_err());
        assert!(validate_domain_pack_output("acl2", "", "HARD ACL2 ERROR in ADD-UNARY\n").is_err());
        assert!(validate_domain_pack_output("acl2", "ACL2 Error in (DEFTHM ...): bad form\n", "").is_err());
        assert!(validate_domain_pack_output("acl2", "**ABORT** proof aborted\n", "").is_err());

        // SMT-LIB
        assert!(validate_domain_pack_output("smt-lib", "sat\nunsat\n", "").is_ok());
        assert!(validate_domain_pack_output("smt-lib", "(error \"line 4 column 2: unknown constant\")\n", "").is_err());
        assert!(validate_domain_pack_output("smt-lib", "sat\n", "(error \"parse failure\")\n").is_err());

        // TPTP
        assert!(validate_domain_pack_output("tptp", "% SZS status Theorem for test\n", "").is_ok());
        assert!(validate_domain_pack_output("tptp", "% SZS status Unsatisfiable for test\n", "").is_ok());
        assert!(validate_domain_pack_output("tptp", "% SZS status Satisfiable for test\n", "").is_ok());
        assert!(validate_domain_pack_output("tptp", "% SZS status CounterSatisfiable for test\n", "").is_err());
        assert!(validate_domain_pack_output("tptp", "% SZS status GaveUp for test\n", "").is_err());
        assert!(validate_domain_pack_output("tptp", "% SZS status Timeout for test\n", "").is_err());
        assert!(validate_domain_pack_output("tptp", "Finished with no SZS status\n", "").is_err());

        // Dafny
        assert!(validate_domain_pack_output("dafny", "Dafny program verifier finished with 3 verified, 0 errors\n", "").is_ok());
        assert!(validate_domain_pack_output("dafny", "Dafny program verifier finished with 2 verified, 1 error\n", "").is_err());
        assert!(validate_domain_pack_output("dafny", "Dafny program verifier finished with 0 verified, 2 errors\n", "").is_err());
        assert!(validate_domain_pack_output("dafny", "Dafny exited early\n", "").is_err());

        // TLA+
        assert!(validate_domain_pack_output("tlaplus", "Model checking completed. No error has been found.\n", "").is_ok());
        assert!(validate_domain_pack_output("tlaplus", "Error: Invariant ArithmeticInvariant is violated.\n", "").is_err());
        assert!(validate_domain_pack_output("tlaplus", "Invariant Safety is violated.\n", "").is_err());

        // Quint
        assert!(validate_domain_pack_output("quint", "  1 passing (42ms)\n", "").is_ok());
        assert!(validate_domain_pack_output("quint", "  0 passing (15ms)\n  1 failed\n", "").is_err());
        assert!(validate_domain_pack_output("quint", "  1) natCommutativityTest failed after 1 test(s)\n", "").is_err());

        // Other domain-pack tools accept exit 0 cleanly
        assert!(validate_domain_pack_output("rocq", "", "").is_ok());
        assert!(validate_domain_pack_output("cue", "{\"ok\":true}\n", "").is_ok());
    }

    #[cfg(unix)]
    #[test]
    fn domain_pack_execution_skips_iterations_hashes_spec_and_validates_output() {
        let temporary = unique_temporary_directory("domain-pack-exec");
        let rule_directory = temporary.join("rule").join("pack-formal");
        fs::create_dir_all(&rule_directory).expect("create rule dir");
        let spec_contents = b"# Formal pack specification\n";
        fs::write(rule_directory.join("specification.md"), spec_contents).expect("write spec");

        let bench_directory = temporary
            .join("base")
            .join("maude")
            .join("benchmarks")
            .join("01-nat-commutativity");
        fs::create_dir_all(&bench_directory).expect("create bench dir");
        fs::write(bench_directory.join("code.maude"), "fmod CODE is endfm\n").expect("write code");
        fs::write(bench_directory.join("test.maude"), "red true .\n").expect("write test");

        let fixtures = ensure_fixtures(&temporary).expect("ensure fixtures");
        let options = SuiteOptions {
            language_filter: Some("maude".to_string()),
            configuration_filter: None,
            benchmark_filter: None,
            profile: Profile::Verify,
            runs: 1,
            iterations: 7,
            sandbox_mode: SandboxMode::Off,
            adversarial: false,
            allow_untrusted_host: true,
            output_path: None,
            root_directory: Some(temporary.clone()),
        };
        let context = RunContext {
            root_directory: &temporary,
            fixtures: &fixtures,
            options: &options,
        };

        // Passing run: also asserts no `--iterations` argument was appended.
        let passing_manifest: LanguageManifest = serde_json::from_str(
            r#"{
                "slug": "maude",
                "name": "Maude",
                "domainPack": "pack-formal",
                "entry": "test.maude",
                "codeEntry": "code.maude",
                "testEntry": "test.maude",
                "versionCommand": ["/bin/echo", "3.4"],
                "runCommand": ["/bin/sh", "-c", "if [ \"$#\" -gt 0 ]; then echo \"unexpected args: $*\" >&2; exit 2; fi; echo 'result Bool: true'", "sh"]
            }"#,
        )
        .expect("parse passing manifest");
        let passing_configuration = resolve_configurations(&passing_manifest, None)
            .expect("resolve passing")
            .pop()
            .expect("one configuration");
        let mut cache = ValidationCache::default();
        let pass_result = run_benchmark_for_language(
            &context,
            &passing_manifest,
            &passing_configuration,
            "3.4",
            "01-nat-commutativity",
            &mut cache,
        );
        assert_eq!(pass_result.status, ResultStatus::Pass);
        assert_eq!(
            pass_result.spec_hash.as_deref(),
            Some(sha256_bytes(spec_contents).as_str())
        );

        // Silent exit-0 failure must produce OutputMismatch, never Pass.
        let failing_manifest: LanguageManifest = serde_json::from_str(
            r#"{
                "slug": "maude",
                "name": "Maude",
                "domainPack": "pack-formal",
                "entry": "test.maude",
                "codeEntry": "code.maude",
                "testEntry": "test.maude",
                "versionCommand": ["/bin/echo", "3.4"],
                "runCommand": ["/bin/sh", "-c", "echo 'result Bool: false'; exit 0"]
            }"#,
        )
        .expect("parse failing manifest");
        let failing_configuration = resolve_configurations(&failing_manifest, None)
            .expect("resolve failing")
            .pop()
            .expect("one configuration");
        let fail_result = run_benchmark_for_language(
            &context,
            &failing_manifest,
            &failing_configuration,
            "3.4",
            "01-nat-commutativity",
            &mut cache,
        );
        assert_eq!(fail_result.status, ResultStatus::OutputMismatch);

        let _ = fs::remove_dir_all(&temporary);
    }
}

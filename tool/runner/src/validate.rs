//! Independent output validators for all 8 core codework benchmarks.
//!
//! Computes reference answers directly from benchmark inputs and never
//! trusts self-reported claims from benchmark submissions.

use crate::generate::JobSpecification;
use crate::server::ServerMetrics;
use std::collections::HashMap;
use std::fmt::Write as _;
use std::fs;
use std::path::{Path, PathBuf};

#[derive(Debug, Clone)]
pub struct MatrixSummary {
    pub size: usize,
    pub trace: f64,
    pub sum: f64,
    pub corners: [f64; 3],
}

#[derive(Default)]
pub struct ValidationCache {
    matrices: HashMap<PathBuf, MatrixSummary>,
    images: HashMap<(PathBuf, usize, usize), Vec<u8>>,
}

fn normalize_output(stdout: &str) -> String {
    stdout.trim().replace("\r\n", "\n")
}

fn is_unsigned_integer(token: &str) -> bool {
    !token.is_empty() && token.bytes().all(|byte| byte.is_ascii_digit())
}

fn parse_signed_decimal(token: &str) -> Option<f64> {
    let body = token.strip_prefix('-').unwrap_or(token);
    let (whole, fraction) = body.split_once('.')?;
    if !is_unsigned_integer(whole) || !is_unsigned_integer(fraction) {
        return None;
    }
    token.parse::<f64>().ok()
}

fn clamp_index(value: isize, upper: usize) -> usize {
    if value < 0 {
        0
    } else if (value as usize) > upper {
        upper
    } else {
        value as usize
    }
}

// 01-hello-world

pub fn validate_hello_world(stdout: &str) -> Result<(), String> {
    let trimmed = stdout
        .strip_suffix("\r\n")
        .or_else(|| stdout.strip_suffix('\n'))
        .unwrap_or(stdout);
    if trimmed != "Hello, world!" {
        return Err(format!("Expected \"Hello, world!\", received {trimmed:?}"));
    }
    Ok(())
}

// 02-prime-sieve

pub fn expected_prime_sieve(limit: usize) -> (usize, usize, u128) {
    if limit < 2 {
        return (0, 0, 0);
    }
    let mut is_prime = vec![1u8; limit + 1];
    is_prime[0] = 0;
    is_prime[1] = 0;

    let mut factor = 2usize;
    while factor * factor <= limit {
        if is_prime[factor] != 0 {
            let mut multiple = factor * factor;
            while multiple <= limit {
                is_prime[multiple] = 0;
                multiple += factor;
            }
        }
        factor += 1;
    }

    let mut count = 0usize;
    let mut last_prime = 0usize;
    let mut sum = 0u128;
    for (number, &flag) in is_prime.iter().enumerate().skip(2) {
        if flag != 0 {
            count += 1;
            last_prime = number;
            sum += number as u128;
        }
    }
    (count, last_prime, sum)
}

pub fn validate_prime_sieve(limit: usize, stdout: &str) -> Result<(), String> {
    let (count, last_prime, sum) = expected_prime_sieve(limit);
    let expected = format!("{count} {last_prime} {sum}");
    let actual = stdout.trim();
    if actual != expected {
        return Err(format!(
            "Prime sieve({limit}): expected \"{expected}\", got \"{actual}\""
        ));
    }
    Ok(())
}

// 03-binary-trees

pub fn expected_binary_trees(maximum_depth: usize) -> String {
    let minimum_depth = 4usize;
    let effective_maximum = maximum_depth.max(minimum_depth + 2);
    let stretch_depth = effective_maximum + 1;
    let check = |depth: usize| (1u64 << (depth + 1)) - 1;

    let mut output = String::new();
    let _ = writeln!(
        output,
        "stretch tree of depth {stretch_depth}\t check: {}",
        check(stretch_depth)
    );
    let mut depth = minimum_depth;
    while depth <= effective_maximum {
        let iterations = 1u64 << (effective_maximum - depth + minimum_depth);
        let _ = writeln!(
            output,
            "{iterations}\t trees of depth {depth}\t check: {}",
            iterations * check(depth)
        );
        depth += 2;
    }
    let _ = write!(
        output,
        "long lived tree of depth {effective_maximum}\t check: {}",
        check(effective_maximum)
    );
    output
}

pub fn validate_binary_trees(maximum_depth: usize, stdout: &str) -> Result<(), String> {
    let expected = expected_binary_trees(maximum_depth);
    let actual = normalize_output(stdout);
    if actual != expected {
        return Err(format!(
            "Binary trees({maximum_depth}) mismatch.\nExpected:\n{expected}\nActual:\n{actual}"
        ));
    }
    Ok(())
}

// 04-word-frequency

pub fn expected_word_frequency(file_path: &Path, top_count: usize) -> Result<String, String> {
    let bytes = fs::read(file_path)
        .map_err(|error| format!("failed to read {}: {error}", file_path.display()))?;
    let mut counts: HashMap<String, usize> = HashMap::new();
    let mut total = 0usize;
    let mut word = Vec::new();

    for &byte in &bytes {
        if byte.is_ascii_alphabetic() {
            word.push(byte.to_ascii_lowercase());
        } else if !word.is_empty() {
            let key = String::from_utf8(std::mem::take(&mut word)).unwrap_or_default();
            *counts.entry(key).or_insert(0) += 1;
            total += 1;
        }
    }
    if !word.is_empty() {
        let key = String::from_utf8(word).unwrap_or_default();
        *counts.entry(key).or_insert(0) += 1;
        total += 1;
    }

    let mut entries: Vec<(String, usize)> = counts.into_iter().collect();
    entries.sort_by(|left, right| right.1.cmp(&left.1).then_with(|| left.0.cmp(&right.0)));

    let mut lines: Vec<String> = entries
        .iter()
        .take(top_count)
        .map(|(text, count)| format!("{text} {count}"))
        .collect();
    lines.push(format!("total {total} unique {}", entries.len()));
    Ok(lines.join("\n"))
}

pub fn validate_word_frequency(
    file_path: &Path,
    top_count: usize,
    stdout: &str,
) -> Result<(), String> {
    let expected = expected_word_frequency(file_path, top_count)?;
    let actual = normalize_output(stdout);
    if actual != expected {
        return Err(format!(
            "Word frequency mismatch.\nExpected:\n{expected}\nActual:\n{actual}"
        ));
    }
    Ok(())
}

// 05-matrix-multiplication

pub fn expected_matrix_summary(file_path: &Path) -> Result<MatrixSummary, String> {
    let content = fs::read_to_string(file_path)
        .map_err(|error| format!("failed to read {}: {error}", file_path.display()))?;
    let mut tokens = content.split_whitespace();
    let size: usize = tokens
        .next()
        .and_then(|value| value.parse().ok())
        .ok_or_else(|| format!("malformed matrix size in {}", file_path.display()))?;
    let count = size * size;

    let mut left = vec![0.0f64; count];
    let mut right = vec![0.0f64; count];
    for value in &mut left {
        *value = tokens
            .next()
            .and_then(|item| item.parse().ok())
            .ok_or_else(|| "unexpected end of left matrix".to_string())?;
    }
    for value in &mut right {
        *value = tokens
            .next()
            .and_then(|item| item.parse().ok())
            .ok_or_else(|| "unexpected end of right matrix".to_string())?;
    }

    let mut product = vec![0.0f64; count];
    for row in 0..size {
        let row_offset = row * size;
        for pivot in 0..size {
            let factor = left[row_offset + pivot];
            let pivot_offset = pivot * size;
            for column in 0..size {
                product[row_offset + column] += factor * right[pivot_offset + column];
            }
        }
    }

    let trace: f64 = (0..size).map(|index| product[index * size + index]).sum();
    let sum: f64 = product.iter().sum();
    let middle = size / 2;
    Ok(MatrixSummary {
        size,
        trace,
        sum,
        corners: [
            product[0],
            product[middle * size + middle],
            product[count - 1],
        ],
    })
}

pub fn validate_matrix_multiplication(
    file_path: &Path,
    stdout: &str,
    cache: &mut ValidationCache,
) -> Result<(), String> {
    let reference = if let Some(cached) = cache.matrices.get(file_path) {
        cached.clone()
    } else {
        let computed = expected_matrix_summary(file_path)?;
        cache
            .matrices
            .insert(file_path.to_path_buf(), computed.clone());
        computed
    };

    let normalized = normalize_output(stdout);
    let lines: Vec<&str> = normalized.split('\n').collect();
    if lines.len() != 4 {
        return Err(format!(
            "Expected 4 output lines for matrix multiplication, got {}: {lines:?}",
            lines.len()
        ));
    }

    fn parse_two<'a>(line: &'a str, prefix: &str) -> Option<&'a str> {
        let mut parts = line.split_whitespace();
        let head = parts.next()?;
        let value = parts.next()?;
        if head != prefix || parts.next().is_some() {
            return None;
        }
        Some(value)
    }

    let size_token = parse_two(lines[0], "size").filter(|value| is_unsigned_integer(value));
    let trace_value = parse_two(lines[1], "trace").and_then(parse_signed_decimal);
    let sum_value = parse_two(lines[2], "sum").and_then(parse_signed_decimal);
    let corner_parts: Vec<&str> = lines[3].split_whitespace().collect();
    let corners = if corner_parts.len() == 4 && corner_parts[0] == "corners" {
        match (
            parse_signed_decimal(corner_parts[1]),
            parse_signed_decimal(corner_parts[2]),
            parse_signed_decimal(corner_parts[3]),
        ) {
            (Some(first), Some(second), Some(third)) => Some([first, second, third]),
            _ => None,
        }
    } else {
        None
    };

    let (Some(size_str), Some(trace), Some(sum), Some(actual_corners)) =
        (size_token, trace_value, sum_value, corners)
    else {
        return Err(format!("Malformed matrix output:\n{normalized}"));
    };

    let actual_size: usize = size_str.parse().unwrap_or(0);
    if actual_size != reference.size {
        return Err(format!(
            "Size mismatch: expected {}, got {actual_size}",
            reference.size
        ));
    }

    let tolerance = 1e-4;
    let comparisons = [
        ("trace", trace, reference.trace),
        ("sum", sum, reference.sum),
        ("c00", actual_corners[0], reference.corners[0]),
        ("cmid", actual_corners[1], reference.corners[1]),
        ("clast", actual_corners[2], reference.corners[2]),
    ];
    let failures: Vec<String> = comparisons
        .iter()
        .filter_map(|(label, actual, expected)| {
            let difference = (actual - expected).abs();
            (difference > tolerance).then(|| {
                format!("{label} diff {difference} > {tolerance} (actual={actual}, expected={expected})")
            })
        })
        .collect();

    if !failures.is_empty() {
        return Err(format!(
            "Matrix numerical check failed: {}",
            failures.join("; ")
        ));
    }
    Ok(())
}

// 06-expression-evaluator

enum Expression {
    Number(f64),
    Variable(String),
    Negate(Box<Expression>),
    Binary {
        operator: char,
        left: Box<Expression>,
        right: Box<Expression>,
    },
    Let {
        name: String,
        value: Box<Expression>,
        body: Box<Expression>,
    },
    Call {
        name: String,
        arguments: Vec<Expression>,
    },
}

fn tokenize_sexp(line: &str) -> Vec<&str> {
    let bytes = line.as_bytes();
    let mut tokens = Vec::new();
    let mut index = 0;
    while index < bytes.len() {
        let byte = bytes[index];
        if byte.is_ascii_whitespace() {
            index += 1;
            continue;
        }
        if byte == b'(' || byte == b')' {
            tokens.push(&line[index..index + 1]);
            index += 1;
            continue;
        }
        let start = index;
        while index < bytes.len()
            && !bytes[index].is_ascii_whitespace()
            && bytes[index] != b'('
            && bytes[index] != b')'
        {
            index += 1;
        }
        tokens.push(&line[start..index]);
    }
    tokens
}

fn is_identifier(token: &str) -> bool {
    let mut bytes = token.bytes();
    let Some(first) = bytes.next() else {
        return false;
    };
    (first.is_ascii_alphabetic() || first == b'_')
        && bytes.all(|byte| byte.is_ascii_alphanumeric() || byte == b'_')
}

fn is_number_token(token: &str) -> bool {
    let body = token.strip_prefix('-').unwrap_or(token);
    if let Some((whole, fraction)) = body.split_once('.') {
        is_unsigned_integer(whole) && is_unsigned_integer(fraction)
    } else {
        is_unsigned_integer(body)
    }
}

fn parse_expression(tokens: &[&str], position: &mut usize) -> Result<Expression, &'static str> {
    let token = *tokens.get(*position).ok_or("syntax_error")?;
    *position += 1;
    if token == ")" {
        return Err("syntax_error");
    }
    if token != "(" {
        if is_number_token(token) {
            let value = token.parse::<f64>().map_err(|_| "syntax_error")?;
            return Ok(Expression::Number(value));
        }
        if is_identifier(token) {
            return Ok(Expression::Variable(token.to_string()));
        }
        return Err("syntax_error");
    }

    let head = *tokens.get(*position).ok_or("syntax_error")?;
    if head == ")" {
        return Err("syntax_error");
    }
    *position += 1;

    match head {
        "let" => {
            let name = *tokens.get(*position).ok_or("syntax_error")?;
            *position += 1;
            if !is_identifier(name) {
                return Err("syntax_error");
            }
            let value = parse_expression(tokens, position)?;
            let body = parse_expression(tokens, position)?;
            if tokens.get(*position).copied() != Some(")") {
                return Err("syntax_error");
            }
            *position += 1;
            Ok(Expression::Let {
                name: name.to_string(),
                value: Box::new(value),
                body: Box::new(body),
            })
        }
        "call" => {
            let name = *tokens.get(*position).ok_or("syntax_error")?;
            *position += 1;
            if !is_identifier(name) {
                return Err("syntax_error");
            }
            let mut arguments = Vec::new();
            while tokens.get(*position).copied() != Some(")") {
                if *position >= tokens.len() {
                    return Err("syntax_error");
                }
                arguments.push(parse_expression(tokens, position)?);
            }
            *position += 1;
            Ok(Expression::Call {
                name: name.to_string(),
                arguments,
            })
        }
        "neg" | "+" | "-" | "*" | "/" => {
            let mut arguments = Vec::new();
            while tokens.get(*position).copied() != Some(")") {
                if *position >= tokens.len() {
                    return Err("syntax_error");
                }
                arguments.push(parse_expression(tokens, position)?);
            }
            *position += 1;
            if head == "neg" {
                if arguments.len() != 1 {
                    return Err("arity_mismatch");
                }
                return Ok(Expression::Negate(Box::new(arguments.remove(0))));
            }
            if arguments.len() != 2 {
                return Err("arity_mismatch");
            }
            let right = arguments.pop().unwrap();
            let left = arguments.pop().unwrap();
            Ok(Expression::Binary {
                operator: head.as_bytes()[0] as char,
                left: Box::new(left),
                right: Box::new(right),
            })
        }
        _ => Err("syntax_error"),
    }
}

fn evaluate_expression(
    expression: &Expression,
    environment: &HashMap<String, f64>,
) -> Result<f64, &'static str> {
    match expression {
        Expression::Number(value) => Ok(*value),
        Expression::Variable(name) => environment.get(name).copied().ok_or("unbound_variable"),
        Expression::Negate(inner) => Ok(-evaluate_expression(inner, environment)?),
        Expression::Binary {
            operator,
            left,
            right,
        } => {
            let lhs = evaluate_expression(left, environment)?;
            let rhs = evaluate_expression(right, environment)?;
            let output = match operator {
                '+' => lhs + rhs,
                '-' => lhs - rhs,
                '*' => lhs * rhs,
                '/' => {
                    if rhs == 0.0 {
                        return Err("division_by_zero");
                    }
                    lhs / rhs
                }
                _ => return Err("syntax_error"),
            };
            if !output.is_finite() {
                return Err("division_by_zero");
            }
            Ok(output)
        }
        Expression::Let { name, value, body } => {
            let bound = evaluate_expression(value, environment)?;
            let mut child = environment.clone();
            child.insert(name.clone(), bound);
            evaluate_expression(body, &child)
        }
        Expression::Call { name, arguments } => {
            let expected_arity = match name.as_str() {
                "abs" => 1,
                "min" | "max" | "pow" => 2,
                "clamp" => 3,
                _ => return Err("unknown_function"),
            };
            if arguments.len() != expected_arity {
                return Err("arity_mismatch");
            }
            let values: Vec<f64> = arguments
                .iter()
                .map(|argument| evaluate_expression(argument, environment))
                .collect::<Result<_, _>>()?;
            let output = match name.as_str() {
                "abs" => values[0].abs(),
                "min" => values[0].min(values[1]),
                "max" => values[0].max(values[1]),
                "pow" => values[0].powf(values[1]),
                "clamp" => values[0].max(values[1]).min(values[2]),
                _ => unreachable!(),
            };
            if !output.is_finite() {
                return Err("division_by_zero");
            }
            Ok(output)
        }
    }
}

pub fn expected_expression_lines(file_path: &Path) -> Result<Vec<String>, String> {
    let content = fs::read_to_string(file_path)
        .map_err(|error| format!("failed to read {}: {error}", file_path.display()))?;
    let mut expected = Vec::new();
    let empty_environment = HashMap::new();

    for raw_line in content.lines() {
        let line = raw_line.trim();
        if line.is_empty() || line.starts_with('#') {
            continue;
        }
        let tokens = tokenize_sexp(line);
        let mut position = 0;
        let evaluation = parse_expression(&tokens, &mut position).and_then(|expression| {
            if position != tokens.len() {
                return Err("syntax_error");
            }
            evaluate_expression(&expression, &empty_environment)
        });
        match evaluation {
            Ok(value) => {
                let normalized = if value.abs() < 1e-12 { 0.0 } else { value };
                expected.push(format!("ok {normalized:.6}"));
            }
            Err(code) => expected.push(format!("error {code}")),
        }
    }
    Ok(expected)
}

pub fn validate_expression_evaluator(file_path: &Path, stdout: &str) -> Result<(), String> {
    let expected = expected_expression_lines(file_path)?;
    let normalized = normalize_output(stdout);
    let actual: Vec<&str> = normalized.split('\n').collect();
    if actual.len() != expected.len() {
        return Err(format!(
            "Expected {} lines, got {}",
            expected.len(),
            actual.len()
        ));
    }

    for (index, (expected_line, actual_line)) in expected.iter().zip(actual.iter()).enumerate() {
        if expected_line.starts_with("error ") {
            if actual_line != expected_line {
                return Err(format!(
                    "Line {}: expected \"{expected_line}\", got \"{actual_line}\"",
                    index + 1
                ));
            }
        } else {
            let expected_value = expected_line
                .strip_prefix("ok ")
                .and_then(parse_signed_decimal)
                .unwrap_or(0.0);
            let mut parts = actual_line.split_whitespace();
            let actual_value = match (parts.next(), parts.next(), parts.next()) {
                (Some("ok"), Some(number), None) => parse_signed_decimal(number),
                _ => None,
            };
            let Some(actual_number) = actual_value else {
                return Err(format!(
                    "Line {}: expected \"{expected_line}\", got \"{actual_line}\"",
                    index + 1
                ));
            };
            if (actual_number - expected_value).abs() > 1e-5 {
                return Err(format!(
                    "Line {}: expected {expected_value:.6}, got {actual_number}",
                    index + 1
                ));
            }
        }
    }
    Ok(())
}

// 07-concurrent-tasks

pub fn validate_concurrent_tasks(
    specifications: &[JobSpecification],
    concurrency: usize,
    stdout: &str,
    metrics: &ServerMetrics,
) -> Result<(), String> {
    let mut sorted: Vec<&JobSpecification> = specifications.iter().collect();
    sorted.sort_by(|left, right| left.id.cmp(&right.id));

    let mut expected_lines = Vec::with_capacity(sorted.len() + 1);
    let mut ok_count = 0usize;
    let mut fail_count = 0usize;
    let mut checksum = 0u64;

    for specification in sorted {
        if specification.delay_milliseconds > specification.timeout_milliseconds + 50 {
            expected_lines.push(format!("{} timeout", specification.id));
            fail_count += 1;
        } else if specification.status != 200 {
            expected_lines.push(format!(
                "{} http_error {}",
                specification.id, specification.status
            ));
            fail_count += 1;
        } else {
            expected_lines.push(format!("{} ok {}", specification.id, specification.value));
            ok_count += 1;
            checksum += specification.value;
        }
    }
    expected_lines.push(format!(
        "completed {ok_count} failed {fail_count} checksum {checksum}"
    ));

    let expected = expected_lines.join("\n");
    let actual = normalize_output(stdout);
    if actual != expected {
        return Err(format!(
            "Concurrent tasks output mismatch.\nExpected:\n{expected}\nActual:\n{actual}"
        ));
    }

    if metrics.maximum_in_flight > concurrency {
        return Err(format!(
            "Concurrency limit exceeded: observed maxInFlight={} > limit={concurrency}",
            metrics.maximum_in_flight
        ));
    }
    if specifications.len() >= 4 && concurrency >= 2 && metrics.maximum_in_flight < 2 {
        return Err(format!(
            "Expected concurrent execution (maxInFlight >= 2), observed maxInFlight={}",
            metrics.maximum_in_flight
        ));
    }
    Ok(())
}

// 08-image-processing

struct PnmHeader {
    width: usize,
    height: usize,
    data_offset: usize,
}

fn parse_pnm_header(bytes: &[u8], expected_magic: &str) -> Result<PnmHeader, String> {
    let mut index = 0usize;
    let mut tokens = Vec::with_capacity(4);
    let is_space = |byte: u8| matches!(byte, b' ' | b'\t' | b'\n' | b'\r');

    while tokens.len() < 4 && index < bytes.len() {
        while index < bytes.len() && is_space(bytes[index]) {
            index += 1;
        }
        if index < bytes.len() && bytes[index] == b'#' {
            while index < bytes.len() && bytes[index] != b'\n' {
                index += 1;
            }
            continue;
        }
        let start = index;
        while index < bytes.len() && !is_space(bytes[index]) && bytes[index] != b'#' {
            index += 1;
        }
        if index > start {
            tokens.push(String::from_utf8_lossy(&bytes[start..index]).into_owned());
        }
    }

    if tokens.len() < 4 || tokens[0] != expected_magic {
        return Err(format!(
            "Invalid {expected_magic} header: {}",
            tokens.join(" ")
        ));
    }
    let width: usize = tokens[1]
        .parse()
        .map_err(|_| format!("Invalid width: {}", tokens[1]))?;
    let height: usize = tokens[2]
        .parse()
        .map_err(|_| format!("Invalid height: {}", tokens[2]))?;
    let maximum_value: usize = tokens[3]
        .parse()
        .map_err(|_| format!("Invalid maxval: {}", tokens[3]))?;
    if maximum_value != 255 {
        return Err(format!("Unsupported maxval {maximum_value}"));
    }
    let data_offset = index + 1;
    if data_offset > bytes.len() {
        return Err("Truncated PNM header".to_string());
    }
    Ok(PnmHeader {
        width,
        height,
        data_offset,
    })
}

pub fn expected_image_pixels(
    input_ppm_path: &Path,
    output_width: usize,
    output_height: usize,
) -> Result<Vec<u8>, String> {
    let raw = fs::read(input_ppm_path)
        .map_err(|error| format!("failed to read {}: {error}", input_ppm_path.display()))?;
    let header = parse_pnm_header(&raw, "P6")?;
    let input_width = header.width;
    let input_height = header.height;
    let input_count = input_width * input_height;
    if raw.len() < header.data_offset + input_count * 3 {
        return Err("Input PPM payload truncated".to_string());
    }

    let mut grayscale = vec![0.0f64; input_count];
    for (index, slot) in grayscale.iter_mut().enumerate() {
        let offset = header.data_offset + index * 3;
        *slot = 0.299 * f64::from(raw[offset])
            + 0.587 * f64::from(raw[offset + 1])
            + 0.114 * f64::from(raw[offset + 2]);
    }

    let output_count = output_width * output_height;
    let mut resized = vec![0.0f64; output_count];
    for destination_y in 0..output_height {
        let source_y = if output_height > 1 {
            (destination_y as f64 * (input_height - 1) as f64) / (output_height - 1) as f64
        } else {
            0.0
        };
        let y0 = source_y.floor() as usize;
        let y1 = (y0 + 1).min(input_height - 1);
        let fraction_y = source_y - y0 as f64;
        for destination_x in 0..output_width {
            let source_x = if output_width > 1 {
                (destination_x as f64 * (input_width - 1) as f64) / (output_width - 1) as f64
            } else {
                0.0
            };
            let x0 = source_x.floor() as usize;
            let x1 = (x0 + 1).min(input_width - 1);
            let fraction_x = source_x - x0 as f64;
            let top_left = grayscale[y0 * input_width + x0];
            let top_right = grayscale[y0 * input_width + x1];
            let bottom_left = grayscale[y1 * input_width + x0];
            let bottom_right = grayscale[y1 * input_width + x1];
            resized[destination_y * output_width + destination_x] =
                (1.0 - fraction_x) * (1.0 - fraction_y) * top_left
                    + fraction_x * (1.0 - fraction_y) * top_right
                    + (1.0 - fraction_x) * fraction_y * bottom_left
                    + fraction_x * fraction_y * bottom_right;
        }
    }

    let weights = [1.0f64, 4.0, 6.0, 4.0, 1.0];
    let mut blurred = vec![0.0f64; output_count];
    for y in 0..output_height {
        for x in 0..output_width {
            let mut accumulator = 0.0f64;
            for kernel_y in -2isize..=2 {
                let sample_y = clamp_index(y as isize + kernel_y, output_height - 1);
                let weight_y = weights[(kernel_y + 2) as usize];
                for kernel_x in -2isize..=2 {
                    let sample_x = clamp_index(x as isize + kernel_x, output_width - 1);
                    accumulator += resized[sample_y * output_width + sample_x]
                        * weight_y
                        * weights[(kernel_x + 2) as usize];
                }
            }
            blurred[y * output_width + x] = accumulator / 256.0;
        }
    }

    let mut edges = vec![0.0f64; output_count];
    let mut minimum_value = f64::INFINITY;
    let mut maximum_value = f64::NEG_INFINITY;
    for y in 0..output_height {
        let row_above = clamp_index(y as isize - 1, output_height - 1) * output_width;
        let row_center = y * output_width;
        let row_below = clamp_index(y as isize + 1, output_height - 1) * output_width;
        for x in 0..output_width {
            let left = clamp_index(x as isize - 1, output_width - 1);
            let right = clamp_index(x as isize + 1, output_width - 1);
            let gradient_x = -blurred[row_above + left] + blurred[row_above + right]
                - 2.0 * blurred[row_center + left]
                + 2.0 * blurred[row_center + right]
                - blurred[row_below + left]
                + blurred[row_below + right];
            let gradient_y = -blurred[row_above + left]
                - 2.0 * blurred[row_above + x]
                - blurred[row_above + right]
                + blurred[row_below + left]
                + 2.0 * blurred[row_below + x]
                + blurred[row_below + right];
            let magnitude = gradient_x.hypot(gradient_y);
            edges[row_center + x] = magnitude;
            minimum_value = minimum_value.min(magnitude);
            maximum_value = maximum_value.max(magnitude);
        }
    }

    let mut output = vec![0u8; output_count];
    let span = maximum_value - minimum_value;
    if span >= 1e-12 {
        for (destination, &magnitude) in output.iter_mut().zip(edges.iter()) {
            let scaled = (((magnitude - minimum_value) * 255.0) / span + 0.5).floor();
            *destination = scaled.clamp(0.0, 255.0) as u8;
        }
    }
    Ok(output)
}

pub fn validate_image_processing(
    input_ppm_path: &Path,
    output_pgm_path: &Path,
    output_width: usize,
    output_height: usize,
    stdout: &str,
    cache: &mut ValidationCache,
) -> Result<(), String> {
    if !output_pgm_path.exists() {
        return Err(format!(
            "Output PGM file was not written at {}",
            output_pgm_path.display()
        ));
    }
    let actual_bytes = fs::read(output_pgm_path)
        .map_err(|error| format!("failed to read {}: {error}", output_pgm_path.display()))?;
    let header = parse_pnm_header(&actual_bytes, "P5")
        .map_err(|error| format!("Invalid output PGM: {error}"))?;
    if header.width != output_width || header.height != output_height {
        return Err(format!(
            "PGM dimensions mismatch: expected {output_width}x{output_height}, got {}x{}",
            header.width, header.height
        ));
    }
    let pixel_count = output_width * output_height;
    let payload_length = actual_bytes.len() - header.data_offset;
    if payload_length != pixel_count {
        return Err(format!(
            "PGM payload length mismatch: expected {pixel_count}, got {payload_length}"
        ));
    }

    let cache_key = (input_ppm_path.to_path_buf(), output_width, output_height);
    if !cache.images.contains_key(&cache_key) {
        let computed = expected_image_pixels(input_ppm_path, output_width, output_height)?;
        cache.images.insert(cache_key.clone(), computed);
    }
    let reference = &cache.images[&cache_key];

    let mut maximum_difference = 0u8;
    let mut actual_minimum = 255u8;
    let mut actual_maximum = 0u8;
    let mut actual_sum = 0u64;
    for index in 0..pixel_count {
        let pixel = actual_bytes[header.data_offset + index];
        let difference = pixel.abs_diff(reference[index]);
        maximum_difference = maximum_difference.max(difference);
        actual_minimum = actual_minimum.min(pixel);
        actual_maximum = actual_maximum.max(pixel);
        actual_sum += u64::from(pixel);
    }
    if maximum_difference > 1 {
        return Err(format!(
            "Output image pixel mismatch: maxDiff={maximum_difference} > 1"
        ));
    }

    let line = stdout.trim();
    let parts: Vec<&str> = line.split_whitespace().collect();
    if parts.len() != 10
        || parts[0] != "dimensions"
        || parts[2] != "min"
        || parts[4] != "max"
        || parts[6] != "mean"
        || parts[8] != "sum"
    {
        return Err(format!("Malformed image stdout: \"{line}\""));
    }

    let (width_str, height_str) = parts[1]
        .split_once('x')
        .ok_or_else(|| format!("Malformed image stdout: \"{line}\""))?;
    let parsed_width: usize = width_str
        .parse()
        .map_err(|_| format!("Malformed image stdout: \"{line}\""))?;
    let parsed_height: usize = height_str
        .parse()
        .map_err(|_| format!("Malformed image stdout: \"{line}\""))?;
    let parsed_minimum: u8 = parts[3]
        .parse()
        .map_err(|_| format!("Malformed image stdout: \"{line}\""))?;
    let parsed_maximum: u8 = parts[5]
        .parse()
        .map_err(|_| format!("Malformed image stdout: \"{line}\""))?;
    let reported_mean = parse_signed_decimal(parts[7])
        .ok_or_else(|| format!("Malformed image stdout: \"{line}\""))?;
    let parsed_sum: u64 = parts[9]
        .parse()
        .map_err(|_| format!("Malformed image stdout: \"{line}\""))?;

    let expected_mean = (actual_sum as f64) / (pixel_count as f64);
    if parsed_width != output_width
        || parsed_height != output_height
        || parsed_minimum != actual_minimum
        || parsed_maximum != actual_maximum
        || parsed_sum != actual_sum
        || (reported_mean - expected_mean).abs() > 1e-3
    {
        return Err(format!(
            "Stdout stats do not match saved PGM pixels: got \"{line}\", expected min={actual_minimum} max={actual_maximum} mean={expected_mean:.4} sum={actual_sum}"
        ));
    }
    Ok(())
}

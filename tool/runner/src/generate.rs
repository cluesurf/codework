//! Deterministic fixture generator for all 8 core codework benchmarks.
//!
//! Uses a pinned Mulberry32 PRNG so every platform generates identical
//! corpora, matrices, job schedules, and P6 PPM scenes.

use std::f64::consts::PI;
use std::fmt::Write as _;
use std::fs;
use std::path::{Path, PathBuf};

#[derive(Debug, Clone)]
pub struct JobSpecification {
    pub id: String,
    pub timeout_milliseconds: u64,
    pub delay_milliseconds: u64,
    pub status: u16,
    pub value: u64,
}

#[derive(Debug, Clone)]
pub struct GeneratedFixtures {
    pub word_empty_path: PathBuf,
    pub word_verify_path: PathBuf,
    pub word_bench_path: PathBuf,
    pub matrix_small_path: PathBuf,
    pub matrix_verify_path: PathBuf,
    pub matrix_bench_path: PathBuf,
    pub expressions_path: PathBuf,
    pub jobs_verify_path: PathBuf,
    pub jobs_verify_specifications: Vec<JobSpecification>,
    pub jobs_bench_path: PathBuf,
    pub jobs_bench_specifications: Vec<JobSpecification>,
    pub image_verify_path: PathBuf,
    pub image_bench_path: PathBuf,
}

pub struct Mulberry32 {
    state: u32,
}

impl Mulberry32 {
    pub fn new(seed: u32) -> Self {
        Self { state: seed }
    }

    pub fn next_f64(&mut self) -> f64 {
        self.state = self.state.wrapping_add(0x6d2b_79f5);
        let mut mixed = (self.state ^ (self.state >> 15)).wrapping_mul(1 | self.state);
        mixed = mixed.wrapping_add((mixed ^ (mixed >> 7)).wrapping_mul(61 | mixed)) ^ mixed;
        f64::from(mixed ^ (mixed >> 14)) / 4_294_967_296.0
    }
}

const WORD_VOCABULARY: &[&str] = &[
    "alpha", "beta", "gamma", "delta", "epsilon", "zeta", "theta", "lambda", "sigma", "omega",
    "matrix", "vector", "tensor", "kernel", "pixel", "shader", "parser", "lexer", "syntax",
    "grammar", "token", "stream", "buffer", "arena", "memory", "thread", "worker", "channel",
    "future", "async", "queue", "stack", "graph", "tree", "node", "edge", "vertex", "cache",
    "index", "search", "bench", "verify", "proof", "model", "field", "record", "union", "struct",
    "slice", "range", "bound", "check", "guard", "match", "route", "table", "frame", "layer",
    "mesh", "pulse", "signal", "clock", "scale", "prime",
];

pub const EXPRESSIONS_CONTENT: &str = "\
# Standardized S-expression evaluation suite (valid + error cases)
42
-3.5
(neg 7.25)
(+ 12 30)
(- 10 25)
(* 3.5 4)
(/ 22 4)
(+ (* 3 4) (- 10 2))
(let x 5 (+ x 10))
(let x 5 (let y (* x 2) (+ x y)))
(let x 10 (+ (let x 3 (* x 4)) x))
(call abs (neg 19.5))
(call min 12 4.5)
(call max -8 -2.25)
(call pow 2 10)
(call clamp (call abs (- 2 15)) 0 10)
(let lo -5 (let hi 5 (call clamp -12 lo hi)))
(let a 6 (let b 8 (call pow (+ (* a a) (* b b)) 0.5)))
(- 0 0)
(* -0.0 5)
# Structured error cases
(/ 10 (- 5 5))
(+ unknown_var 1)
(let x 1 (+ x y))
(call bogus 1 2)
(call abs 1 2)
(call clamp 1 2)
(+ 1 2 3)
(neg 1 2)
(+ 1 2
()
(let 123 4 5)
(unknownop 1 2)
(+ 1 2) 3
";

pub fn generate_word_corpus(word_count: usize, seed: u32) -> String {
    let mut random = Mulberry32::new(seed);
    let mut output = String::with_capacity(word_count * 9);
    let vocabulary_length = WORD_VOCABULARY.len();

    for index in 0..word_count {
        let unit = random.next_f64();
        let word_index = ((unit.powf(2.2) * (vocabulary_length as f64)).floor() as usize)
            .min(vocabulary_length - 1);
        let base_word = WORD_VOCABULARY[word_index];
        let casing = random.next_f64();
        let punctuation = random.next_f64();
        let suffix = if punctuation < 0.1 {
            ","
        } else if punctuation < 0.16 {
            "."
        } else if punctuation < 0.2 {
            ":42"
        } else if punctuation < 0.24 {
            "\u{2014}caf\u{00e9}"
        } else {
            ""
        };

        if index % 12 != 0 {
            output.push(' ');
        }
        if casing < 0.15 {
            output.push_str(&base_word.to_ascii_uppercase());
        } else if casing < 0.35 {
            let mut bytes = base_word.as_bytes().iter();
            if let Some(&first) = bytes.next() {
                output.push((first as char).to_ascii_uppercase());
                output.push_str(&base_word[1..]);
            }
        } else {
            output.push_str(base_word);
        }
        output.push_str(suffix);
        if index % 12 == 11 {
            output.push('\n');
        }
    }
    if !output.is_empty() && !output.ends_with('\n') {
        output.push('\n');
    }
    output
}

pub fn generate_matrix_file(size: usize, seed: u32) -> String {
    let mut random = Mulberry32::new(seed);
    let mut output = String::with_capacity(size * size * 14);
    let _ = writeln!(output, "{size}");

    for _ in 0..2 {
        for _ in 0..size {
            for column in 0..size {
                if column > 0 {
                    output.push(' ');
                }
                let value = ((random.next_f64() * 2001.0).floor() - 1000.0) / 100.0;
                let _ = write!(output, "{value:.2}");
            }
            output.push('\n');
        }
    }
    output
}

pub fn generate_jobs(count: usize, seed: u32) -> Vec<JobSpecification> {
    let mut random = Mulberry32::new(seed);
    let mut specifications = Vec::with_capacity(count);
    for index in 0..count {
        let id = format!("job-{:03}", index + 1);
        if index == count / 3 {
            specifications.push(JobSpecification {
                id,
                timeout_milliseconds: 400,
                delay_milliseconds: 25,
                status: 500,
                value: 0,
            });
        } else if index == (2 * count) / 3 {
            // Deliberate timeout: server sleeps 220ms, client timeout is 45ms.
            specifications.push(JobSpecification {
                id,
                timeout_milliseconds: 45,
                delay_milliseconds: 220,
                status: 200,
                value: 999,
            });
        } else {
            let delay_milliseconds = 20 + (random.next_f64() * 35.0).floor() as u64;
            let value = 10 + (random.next_f64() * 990.0).floor() as u64;
            specifications.push(JobSpecification {
                id,
                timeout_milliseconds: 600,
                delay_milliseconds,
                status: 200,
                value,
            });
        }
    }
    specifications
}

pub fn format_jobs_file(specifications: &[JobSpecification]) -> String {
    let mut output = String::from("# job_id timeout_ms\n");
    for specification in specifications {
        let _ = writeln!(
            output,
            "{} {}",
            specification.id, specification.timeout_milliseconds
        );
    }
    output
}

pub fn generate_ppm_scene(width: usize, height: usize) -> Vec<u8> {
    let header = format!("P6\n{width} {height}\n255\n");
    let mut bytes = Vec::with_capacity(header.len() + width * height * 3);
    bytes.extend_from_slice(header.as_bytes());

    let width_f64 = width as f64;
    let height_f64 = height as f64;
    let center_x = width_f64 * 0.5;
    let center_y = height_f64 * 0.5;
    let radius = width_f64.min(height_f64) * 0.28;
    let ring_width = (width_f64 * 0.03).max(2.0);
    let x_scale = (width.saturating_sub(1).max(1)) as f64;
    let y_scale = (height.saturating_sub(1).max(1)) as f64;
    let square_x_start = (width_f64 * 0.1).floor() as usize;
    let square_x_end = (width_f64 * 0.25).floor() as usize;
    let square_y_start = (height_f64 * 0.12).floor() as usize;
    let square_y_end = (height_f64 * 0.28).floor() as usize;

    for y in 0..height {
        let y_f64 = y as f64;
        for x in 0..width {
            let x_f64 = x as f64;
            let distance = (x_f64 - center_x).hypot(y_f64 - center_y);
            let ridge = height_f64 * 0.62
                - ((x_f64 / width_f64) * PI * 3.0).sin() * (height_f64 * 0.14)
                - ((x_f64 / width_f64) * PI * 7.0).cos() * (height_f64 * 0.04);

            let mut red = ((x_f64 / x_scale) * 90.0 + 20.0).floor() as i32;
            let mut green = ((y_f64 / y_scale) * 110.0 + 40.0).floor() as i32;
            let mut blue = 150i32;

            if y_f64 > ridge {
                red = 45 + ((x * 3 + y) % 30) as i32;
                green = 80 + ((x + y * 2) % 35) as i32;
                blue = 50;
            }

            if (distance - radius).abs() < ring_width {
                red = 240;
                green = 210;
                blue = 60;
            } else if distance < radius * 0.45 {
                red = 220;
                green = 70;
                blue = 90;
            }

            if x >= square_x_start
                && x <= square_x_end
                && y >= square_y_start
                && y <= square_y_end
            {
                red = 250;
                green = 250;
                blue = 250;
            }

            bytes.push(red.clamp(0, 255) as u8);
            bytes.push(green.clamp(0, 255) as u8);
            bytes.push(blue.clamp(0, 255) as u8);
        }
    }
    bytes
}

fn write_if_missing<F: FnOnce() -> Vec<u8>>(path: &Path, make_bytes: F) -> Result<(), String> {
    if !path.exists() {
        fs::write(path, make_bytes())
            .map_err(|error| format!("failed to write {}: {error}", path.display()))?;
    }
    Ok(())
}

pub fn ensure_fixtures(root_directory: &Path) -> Result<GeneratedFixtures, String> {
    let directory = root_directory.join("tmp").join("fixtures");
    fs::create_dir_all(&directory)
        .map_err(|error| format!("failed to create {}: {error}", directory.display()))?;

    let word_empty_path = directory.join("words-empty.txt");
    let word_verify_path = directory.join("words-verify.txt");
    let word_bench_path = directory.join("words-bench.txt");
    let matrix_small_path = directory.join("matrix-16.txt");
    let matrix_verify_path = directory.join("matrix-64.txt");
    let matrix_bench_path = directory.join("matrix-128.txt");
    let expressions_path = directory.join("expressions.sexp");
    let jobs_verify_path = directory.join("jobs-verify.txt");
    let jobs_bench_path = directory.join("jobs-bench.txt");
    let image_verify_path = directory.join("scene-64.ppm");
    let image_bench_path = directory.join("scene-256.ppm");

    write_if_missing(&word_empty_path, Vec::new)?;
    write_if_missing(&word_verify_path, || {
        generate_word_corpus(6_000, 101).into_bytes()
    })?;
    write_if_missing(&word_bench_path, || {
        generate_word_corpus(80_000, 202).into_bytes()
    })?;

    write_if_missing(&matrix_small_path, || {
        generate_matrix_file(16, 303).into_bytes()
    })?;
    write_if_missing(&matrix_verify_path, || {
        generate_matrix_file(64, 404).into_bytes()
    })?;
    write_if_missing(&matrix_bench_path, || {
        generate_matrix_file(128, 505).into_bytes()
    })?;

    write_if_missing(&expressions_path, || {
        EXPRESSIONS_CONTENT.as_bytes().to_vec()
    })?;

    let jobs_verify_specifications = generate_jobs(12, 606);
    let jobs_bench_specifications = generate_jobs(24, 707);
    fs::write(
        &jobs_verify_path,
        format_jobs_file(&jobs_verify_specifications),
    )
    .map_err(|error| format!("failed to write {}: {error}", jobs_verify_path.display()))?;
    fs::write(
        &jobs_bench_path,
        format_jobs_file(&jobs_bench_specifications),
    )
    .map_err(|error| format!("failed to write {}: {error}", jobs_bench_path.display()))?;

    write_if_missing(&image_verify_path, || generate_ppm_scene(64, 64))?;
    write_if_missing(&image_bench_path, || generate_ppm_scene(256, 256))?;

    Ok(GeneratedFixtures {
        word_empty_path,
        word_verify_path,
        word_bench_path,
        matrix_small_path,
        matrix_verify_path,
        matrix_bench_path,
        expressions_path,
        jobs_verify_path,
        jobs_verify_specifications,
        jobs_bench_path,
        jobs_bench_specifications,
        image_verify_path,
        image_bench_path,
    })
}

/// Cryptographically-seeded random u32 from `/dev/urandom` (with time+PID fallback)
/// used to generate unseen adversarial inputs that defeat hardcoded benchmark answers.
pub fn random_adversarial_seed() -> u32 {
    use std::io::Read;
    let mut bytes = [0u8; 4];
    if let Ok(mut file) = fs::File::open("/dev/urandom")
        && file.read_exact(&mut bytes).is_ok()
    {
        return u32::from_le_bytes(bytes) | 1;
    }
    let nanos = std::time::SystemTime::now()
        .duration_since(std::time::UNIX_EPOCH)
        .unwrap_or_default()
        .as_nanos();
    ((nanos as u32) ^ (std::process::id().wrapping_mul(0x9e37_79b9))) | 1
}

/// Generates a fresh, unseen S-expression suite combining randomized arithmetic,
/// nested `let` shadowing, `call` builtins, and structured error cases.
pub fn generate_adversarial_expressions(seed: u32) -> String {
    let mut random = Mulberry32::new(seed);
    let mut pick = |low: i64, high: i64| -> i64 {
        let span = (high - low + 1) as f64;
        low + (random.next_f64() * span).floor() as i64
    };
    let a = pick(3, 47);
    let b = pick(5, 59);
    let c = pick(2, 19);
    let d = pick(11, 83);
    let e = pick(-25, -3);
    let f = pick(4, 17);
    let g = pick(2, 9);
    let lo = pick(-15, -2);
    let hi = pick(4, 22);
    let probe = pick(-40, 40);

    format!(
        "# Adversarial randomized S-expression suite (seed {seed})\n\
         {a}\n\
         (neg {b})\n\
         (+ {a} {b})\n\
         (- {d} {a})\n\
         (* {c} {f})\n\
         (/ {d} {c})\n\
         (+ (* {c} {f}) (- {d} {a}))\n\
         (let x {a} (+ x {b}))\n\
         (let x {c} (let y (* x {g}) (+ x y)))\n\
         (let x {d} (+ (let x {c} (* x {f})) x))\n\
         (call abs (neg {e}))\n\
         (call min {d} {a})\n\
         (call max {e} {lo})\n\
         (call pow {g} 4)\n\
         (call clamp {probe} {lo} {hi})\n\
         (/ {a} (- {c} {c}))\n\
         (+ unknown_adversarial_var {a})\n\
         (call unknown_fn {a} {b})\n\
         (+ {a} {b} {c})\n\
         (let 999 {a} {b})\n"
    )
}

/// Generates a randomized P6 PPM image scene whose circle center, radius, and
/// color gradients depend on `seed`, preventing hardcoded output checksums.
pub fn generate_adversarial_ppm_scene(width: usize, height: usize, seed: u32) -> Vec<u8> {
    let mut random = Mulberry32::new(seed);
    let header = format!("P6\n{width} {height}\n255\n");
    let mut bytes = Vec::with_capacity(header.len() + width * height * 3);
    bytes.extend_from_slice(header.as_bytes());

    let width_f64 = width as f64;
    let height_f64 = height as f64;
    let center_x = width_f64 * (0.25 + random.next_f64() * 0.5);
    let center_y = height_f64 * (0.25 + random.next_f64() * 0.5);
    let radius = width_f64.min(height_f64) * (0.18 + random.next_f64() * 0.22);
    let red_base = (20.0 + random.next_f64() * 80.0) as i32;
    let green_base = (30.0 + random.next_f64() * 90.0) as i32;
    let blue_base = (40.0 + random.next_f64() * 140.0) as i32;
    let phase = random.next_f64() * PI * 2.0;

    for y in 0..height {
        let y_f64 = y as f64;
        for x in 0..width {
            let x_f64 = x as f64;
            let distance = (x_f64 - center_x).hypot(y_f64 - center_y);
            let wave = (((x_f64 / width_f64) * PI * 4.0 + phase).sin() * 45.0) as i32;
            let mut red = red_base + ((x * 130) / width.max(1)) as i32 + wave;
            let mut green = green_base + ((y * 120) / height.max(1)) as i32 - wave / 2;
            let mut blue = blue_base;
            if distance < radius {
                red = 235 - ((distance as i32) * 2);
                green = 90 + (wave.abs());
                blue = 210;
            }
            bytes.push(red.clamp(0, 255) as u8);
            bytes.push(green.clamp(0, 255) as u8);
            bytes.push(blue.clamp(0, 255) as u8);
        }
    }
    bytes
}

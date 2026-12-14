mod code;

use std::env;
use std::fs;
use std::io::{self, BufWriter, Write};
use std::process;

fn main() {
    let file_path = match env::args().nth(1) {
        Some(p) => p,
        None => {
            eprintln!("Usage: program <input_file>");
            process::exit(1);
        }
    };

    let content = fs::read_to_string(&file_path).unwrap_or_else(|e| {
        eprintln!("Failed to read {}: {}", file_path, e);
        process::exit(1);
    });

    let stdout = io::stdout();
    let mut out = BufWriter::new(stdout.lock());
    let mut env_stack: Vec<(String, f64)> = Vec::new();

    for raw in content.lines() {
        let line = raw.trim();
        if line.is_empty() || line.starts_with('#') {
            continue;
        }
        env_stack.clear();
        match code::parse_line(line).and_then(|expr| code::eval(&expr, &mut env_stack)) {
            Ok(val) => {
                let normalized = if val.abs() < 1e-12 { 0.0 } else { val };
                writeln!(out, "ok {:.6}", normalized).unwrap();
            }
            Err(err) => {
                writeln!(out, "error {}", err.tag()).unwrap();
            }
        }
    }
}

use std::collections::HashMap;
use std::env;
use std::fs;
use std::io::{self, BufWriter, Write};
use std::process;

fn main() {
    let mut args = env::args().skip(1);
    let file_path = match args.next() {
        Some(p) => p,
        None => {
            eprintln!("Usage: program <input_file> [top_n]");
            process::exit(1);
        }
    };
    let top_n: usize = args
        .next()
        .and_then(|s| s.parse().ok())
        .unwrap_or(10);

    let data = fs::read(&file_path).unwrap_or_else(|e| {
        eprintln!("Failed to read {}: {}", file_path, e);
        process::exit(1);
    });

    let mut counts: HashMap<Vec<u8>, u64> = HashMap::new();
    let mut word: Vec<u8> = Vec::with_capacity(64);
    let mut total: u64 = 0;

    for &b in &data {
        if b.is_ascii_alphabetic() {
            word.push(b.to_ascii_lowercase());
        } else if !word.is_empty() {
            if let Some(c) = counts.get_mut(&word) {
                *c += 1;
            } else {
                counts.insert(word.clone(), 1);
            }
            total += 1;
            word.clear();
        }
    }
    if !word.is_empty() {
        if let Some(c) = counts.get_mut(&word) {
            *c += 1;
        } else {
            counts.insert(word.clone(), 1);
        }
        total += 1;
    }

    let unique = counts.len();
    let mut entries: Vec<(Vec<u8>, u64)> = counts.into_iter().collect();
    entries.sort_unstable_by(|a, b| b.1.cmp(&a.1).then_with(|| a.0.cmp(&b.0)));

    let stdout = io::stdout();
    let mut out = BufWriter::new(stdout.lock());
    for (w, c) in entries.iter().take(top_n) {
        let s = std::str::from_utf8(w).unwrap();
        writeln!(out, "{} {}", s, c).unwrap();
    }
    writeln!(out, "total {} unique {}", total, unique).unwrap();
}

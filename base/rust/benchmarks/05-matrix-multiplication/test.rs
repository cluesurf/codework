mod code;

use std::env;
use std::fs;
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

    let mut tokens = content.split_whitespace();
    let n: usize = tokens
        .next()
        .and_then(|s| s.parse().ok())
        .unwrap_or_else(|| {
            eprintln!("Invalid matrix size");
            process::exit(1);
        });

    let count = n * n;
    let mut a = Vec::with_capacity(count);
    let mut b = Vec::with_capacity(count);

    for _ in 0..count {
        let v: f64 = tokens.next().unwrap().parse().unwrap();
        a.push(v);
    }
    for _ in 0..count {
        let v: f64 = tokens.next().unwrap().parse().unwrap();
        b.push(v);
    }

    let summary = code::multiply_matrices(n, &a, &b);
    println!("size {}", summary.size);
    println!("trace {:.6}", summary.trace);
    println!("sum {:.6}", summary.sum);
    println!(
        "corners {:.6} {:.6} {:.6}",
        summary.corners[0], summary.corners[1], summary.corners[2]
    );
}

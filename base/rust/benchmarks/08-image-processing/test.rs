mod code;

use std::env;
use std::fs;
use std::process;

fn main() {
    let mut args = env::args().skip(1);
    let input_path = args.next().unwrap_or_else(|| {
        eprintln!("Usage: program <input_ppm> <output_pgm> <out_width> <out_height> [workers]");
        process::exit(1);
    });
    let output_path = args.next().unwrap_or_else(|| process::exit(1));
    let out_w: usize = args
        .next()
        .and_then(|s| s.parse().ok())
        .unwrap_or_else(|| process::exit(1));
    let out_h: usize = args
        .next()
        .and_then(|s| s.parse().ok())
        .unwrap_or_else(|| process::exit(1));
    if out_w == 0 || out_h == 0 {
        eprintln!("Invalid output dimensions");
        process::exit(1);
    }
    let workers: usize = args
        .next()
        .and_then(|s| s.parse().ok())
        .unwrap_or(1)
        .max(1);

    let raw = fs::read(&input_path).unwrap_or_else(|e| {
        eprintln!("Failed to read {}: {}", input_path, e);
        process::exit(1);
    });

    let result = code::process_image(&raw, out_w, out_h, workers).unwrap_or_else(|e| {
        eprintln!("{}", e);
        process::exit(1);
    });

    fs::write(&output_path, &result.pgm_bytes).unwrap_or_else(|e| {
        eprintln!("Failed to write {}: {}", output_path, e);
        process::exit(1);
    });

    println!(
        "dimensions {}x{} min {} max {} mean {:.4} sum {}",
        result.width, result.height, result.min_byte, result.max_byte, result.mean, result.sum
    );
}

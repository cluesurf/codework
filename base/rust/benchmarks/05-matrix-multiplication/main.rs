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

    let mut c = vec![0.0_f64; count];
    for i in 0..n {
        let i_row = i * n;
        for k in 0..n {
            let aik = a[i_row + k];
            let k_row = k * n;
            let c_row = &mut c[i_row..i_row + n];
            let b_row = &b[k_row..k_row + n];
            for j in 0..n {
                c_row[j] += aik * b_row[j];
            }
        }
    }

    let mut trace = 0.0_f64;
    for i in 0..n {
        trace += c[i * n + i];
    }
    let mut sum = 0.0_f64;
    for &v in &c {
        sum += v;
    }

    let mid = n / 2;
    println!("size {}", n);
    println!("trace {:.6}", trace);
    println!("sum {:.6}", sum);
    println!(
        "corners {:.6} {:.6} {:.6}",
        c[0],
        c[mid * n + mid],
        c[count - 1]
    );
}

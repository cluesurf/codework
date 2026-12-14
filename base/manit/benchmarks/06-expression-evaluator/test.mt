use std::io;
use std::env;
use std::fs;
use code;

fn main() {
    let arguments: [str] = env::args();
    let content = fs::read_text(arguments[1]);
    for line in content.lines() {
        let trimmed = line.trim();
        if trimmed.len() > 0 && !trimmed.starts_with("#") {
            io::println(code::evaluate_line(trimmed));
        }
    }
}

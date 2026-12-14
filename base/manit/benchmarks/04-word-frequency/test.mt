use std::io;
use std::env;
use std::fs;
use std::fmt;
use code;

fn main() {
    let arguments: [str] = env::args();
    let input_path = arguments[1];
    let mut top_count: int = 10;
    if arguments.len() > 2 {
        top_count = fmt::parse_int(arguments[2]);
    }

    let raw = fs::read_bytes(input_path);
    let summary = code::count_word_frequencies(raw, top_count);
    for entry in summary.entries {
        io::print(entry.word);
        io::print(" ");
        io::println_int(entry.count);
    }
    io::print("total ");
    io::print_int(summary.total_words);
    io::print(" unique ");
    io::println_int(summary.unique_words);
}

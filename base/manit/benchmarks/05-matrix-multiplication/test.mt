use std::io;
use std::env;
use std::fs;
use std::fmt;
use code;

fn main() {
    let arguments: [str] = env::args();
    let content = fs::read_text(arguments[1]);
    let tokens: [str] = fmt::split_whitespace(content);

    let size = fmt::parse_int(tokens[0]);
    let cell_count = size * size;
    let mut matrix_a: [f64] = [];
    let mut matrix_b: [f64] = [];

    let mut index = 0;
    while index < cell_count {
        matrix_a.push(fmt::parse_f64(tokens[1 + index]));
        index = index + 1;
    }
    index = 0;
    while index < cell_count {
        matrix_b.push(fmt::parse_f64(tokens[1 + cell_count + index]));
        index = index + 1;
    }

    let summary = code::multiply_matrices(size, matrix_a, matrix_b);
    io::print("size ");
    io::println_int(summary.size);
    io::println("trace " + fmt::fixed(summary.trace, 6));
    io::println("sum " + fmt::fixed(summary.total_sum, 6));
    io::println(
        "corners "
        + fmt::fixed(summary.corner_first, 6)
        + " "
        + fmt::fixed(summary.corner_middle, 6)
        + " "
        + fmt::fixed(summary.corner_last, 6)
    );
}

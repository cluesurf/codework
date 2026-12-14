use std::io;
use std::env;
use std::fmt;
use code;

fn main() {
    let arguments: [str] = env::args();
    let mut requested_depth: int = 14;
    if arguments.len() > 1 {
        requested_depth = fmt::parse_int(arguments[1]);
    }

    let lines = code::run_binary_trees(requested_depth);
    for line in lines {
        io::println(line);
    }
}

use std::io;
use std::env;
use std::fmt;
use code;

fn main() {
    let arguments: [str] = env::args();
    let mut limit: int = 1000000;
    if arguments.len() > 1 {
        limit = fmt::parse_int(arguments[1]);
    }

    let result = code::sieve_primes(limit);
    io::print_int(result.count);
    io::print(" ");
    io::print_int(result.last_prime);
    io::print(" ");
    io::println_int(result.total_sum);
}

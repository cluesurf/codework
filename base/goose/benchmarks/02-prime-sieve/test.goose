// CLI harness for 02-prime-sieve in Goose.
import os;
import code;

fn parse_i64(text: u8[:]) -> i64 {
    var value: i64 = 0;
    for i in 0..text.len {
        let ch = text[i];
        if ch >= 48 && ch <= 57 {
            value = value * 10 + ((ch - 48) as i64);
        }
    }
    return value;
}

fn main() {
    let cli_args = args();
    let limit: i64 = if cli_args.len > 1 { parse_i64(cli_args[1]) } else { 1000000 };
    let result = prime_sieve(limit);
    print(result.count, " ", result.last_prime, " ", result.sum);
}

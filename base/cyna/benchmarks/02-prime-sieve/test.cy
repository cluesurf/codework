import std.env;
import std.fmt;
import code;

fn main(): i32 {
    const args: List<string> = std.env.args();
    var limit: i64 = 1000000;
    if args.len() > 1 {
        const parsed: ?i64 = std.fmt.parse_i64(args[1]);
        if parsed != none {
            limit = parsed!;
        }
    }

    const res: code.SieveResult = code.sieve_primes(limit);
    print_string(std.fmt.format("{} {} {}", res.count, res.last_prime, res.sum));
    print_newline();
    return 0;
}

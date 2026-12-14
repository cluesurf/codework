app [main!] {
    pf: platform "https://github.com/roc-lang/basic-cli/releases/download/0.28.1/7brgwR8YUqfeGrkdfF1V4GPPN7DnP7ftqub9KcrTEZtr.tar.zst",
}

import pf.Stdout
import pf.OsStr exposing [OsStr]
import Code

parse_limit : List(OsStr) -> U64
parse_limit = |args| {
    match List.get(args, 0) {
        Ok(arg) =>
            match Str.to_u64(OsStr.display(arg)) {
                Ok(n) => n
                Err(_) => 1_000_000
            }
        Err(_) => 1_000_000
    }
}

main! : List(OsStr) => Try({}, _)
main! = |args| {
    limit = parse_limit(args)
    (count, last_prime, sum) = Code.sieve_primes(limit)
    Stdout.line!("${Num.to_str(count)} ${Num.to_str(last_prime)} ${Num.to_str(sum)}")
}

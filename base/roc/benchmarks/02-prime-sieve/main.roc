app [main!] {
    pf: platform "https://github.com/roc-lang/basic-cli/releases/download/0.28.1/7brgwR8YUqfeGrkdfF1V4GPPN7DnP7ftqub9KcrTEZtr.tar.zst",
}

import pf.Stdout
import pf.OsStr exposing [OsStr]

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
    if limit < 2 {
        Stdout.line!("0 0 0")
    } else {
        var $is_prime = List.repeat(1u8, limit + 1)
        $is_prime = List.set($is_prime, 0, 0)
        $is_prime = List.set($is_prime, 1, 0)

        var $p = 2
        while $p * $p <= limit {
            if Result.with_default(List.get($is_prime, $p), 0) == 1 {
                var $m = $p * $p
                while $m <= limit {
                    $is_prime = List.set($is_prime, $m, 0)
                    $m = $m + $p
                }
            }
            $p = $p + 1
        }

        var $count : U64 = 0
        var $last_prime : U64 = 0
        var $sum : U64 = 0
        var $i : U64 = 2
        while $i <= limit {
            if Result.with_default(List.get($is_prime, $i), 0) == 1 {
                $count = $count + 1
                $last_prime = $i
                $sum = $sum + $i
            }
            $i = $i + 1
        }

        Stdout.line!("${Num.to_str($count)} ${Num.to_str($last_prime)} ${Num.to_str($sum)}")
    }
}

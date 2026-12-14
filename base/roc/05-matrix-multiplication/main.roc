app [main!] {
    pf: platform "https://github.com/roc-lang/basic-cli/releases/download/0.28.1/7brgwR8YUqfeGrkdfF1V4GPPN7DnP7ftqub9KcrTEZtr.tar.zst",
}

import pf.File
import pf.Stdout
import pf.Stderr
import pf.OsStr exposing [OsStr]

is_ws : U8 -> Bool
is_ws = |b| b == 32 || b == 9 || b == 10 || b == 13

pad_left_zero : Str, U64 -> Str
pad_left_zero = |s, width| {
    var $out = s
    while List.len(Str.to_utf8($out)) < width {
        $out = "0${$out}"
    }
    $out
}

format_fixed_6 : F64 -> Str
format_fixed_6 = |value| {
    if Num.abs(value) < 1.0e-12 {
        "0.000000"
    } else {
        neg = value < 0.0
        scaled = Num.round(Num.abs(value) * 1_000_000.0)
        if scaled == 0 {
            "0.000000"
        } else {
            whole = scaled // 1_000_000
            frac = scaled % 1_000_000
            sign = if neg { "-" } else { "" }
            "${sign}${Num.to_str(whole)}.${pad_left_zero(Num.to_str(frac), 6)}"
        }
    }
}

parse_numbers : List(U8) -> List(F64)
parse_numbers = |bytes| {
    len = List.len(bytes)
    var $out : List(F64) = []
    var $i : U64 = 0
    while $i < len {
        while $i < len && is_ws(Result.with_default(List.get(bytes, $i), 32)) {
            $i = $i + 1
        }
        start = $i
        while $i < len && !is_ws(Result.with_default(List.get(bytes, $i), 32)) {
            $i = $i + 1
        }
        if $i > start {
            slice = List.sublist(bytes, { start, len: $i - start })
            tok = Result.with_default(Str.from_utf8(slice), "")
            match Str.to_f64(tok) {
                Ok(v) => {
                    $out = List.append($out, v)
                }
                Err(_) => {}
            }
        }
    }
    $out
}

main! : List(OsStr) => Try({}, _)
main! = |args| {
    input_path = match List.get(args, 0) {
        Ok(arg) => OsStr.display(arg)
        Err(_) => {
            Stderr.line!("Usage: main <input_file>")?
            return Err(Exit(1, "missing input_file"))
        }
    }

    bytes = File.read_bytes!(input_path)?
    numbers = parse_numbers(bytes)
    n = Num.to_u64(Num.round(Result.with_default(List.get(numbers, 0), 0.0)))
    count = n * n

    if n == 0 || List.len(numbers) < 1 + 2 * count {
        Stderr.line!("Invalid or incomplete matrix input")?
        return Err(Exit(1, "invalid input"))
    }

    a = List.sublist(numbers, { start: 1, len: count })
    b = List.sublist(numbers, { start: 1 + count, len: count })
    var $c = List.repeat(0.0f64, count)

    var $i : U64 = 0
    while $i < n {
        i_row = $i * n
        var $k : U64 = 0
        while $k < n {
            aik = Result.with_default(List.get(a, i_row + $k), 0.0)
            k_row = $k * n
            var $j : U64 = 0
            while $j < n {
                cur = Result.with_default(List.get($c, i_row + $j), 0.0)
                bkj = Result.with_default(List.get(b, k_row + $j), 0.0)
                $c = List.set($c, i_row + $j, cur + aik * bkj)
                $j = $j + 1
            }
            $k = $k + 1
        }
        $i = $i + 1
    }

    var $trace = 0.0f64
    var $d : U64 = 0
    while $d < n {
        $trace = $trace + Result.with_default(List.get($c, $d * n + $d), 0.0)
        $d = $d + 1
    }

    var $sum = 0.0f64
    for v in $c {
        $sum = $sum + v
    }

    mid = n // 2
    c00 = Result.with_default(List.get($c, 0), 0.0)
    cmid = Result.with_default(List.get($c, mid * n + mid), 0.0)
    clast = Result.with_default(List.get($c, count - 1), 0.0)

    output = Str.join_with([
        "size ${Num.to_str(n)}",
        "trace ${format_fixed_6($trace)}",
        "sum ${format_fixed_6($sum)}",
        "corners ${format_fixed_6(c00)} ${format_fixed_6(cmid)} ${format_fixed_6(clast)}",
    ], "\n")
    Stdout.line!(output)
}

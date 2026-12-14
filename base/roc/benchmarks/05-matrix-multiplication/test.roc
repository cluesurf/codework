app [main!] {
    pf: platform "https://github.com/roc-lang/basic-cli/releases/download/0.28.1/7brgwR8YUqfeGrkdfF1V4GPPN7DnP7ftqub9KcrTEZtr.tar.zst",
}

import pf.File
import pf.Stdout
import pf.Stderr
import pf.OsStr exposing [OsStr]
import code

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
    summary = code.matmul_and_summarize(n, a, b)

    output = Str.join_with([
        "size ${Num.to_str(n)}",
        "trace ${format_fixed_6(summary.trace)}",
        "sum ${format_fixed_6(summary.sum)}",
        "corners ${format_fixed_6(summary.c00)} ${format_fixed_6(summary.cmid)} ${format_fixed_6(summary.clast)}",
    ], "\n")
    Stdout.line!(output)
}

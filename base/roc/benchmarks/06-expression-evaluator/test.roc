app [main!] {
    pf: platform "https://github.com/roc-lang/basic-cli/releases/download/0.28.1/7brgwR8YUqfeGrkdfF1V4GPPN7DnP7ftqub9KcrTEZtr.tar.zst",
}

import pf.File
import pf.Stdout
import pf.Stderr
import pf.OsStr exposing [OsStr]
import code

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
    content = Str.from_utf8(bytes)?
    var $out_lines : List(Str) = []

    for raw in Str.split_on(content, "\n") {
        line = Str.trim(raw)
        if Str.is_empty(line) || Str.starts_with(line, "#") {
            continue
        }
        res_line = match code.eval_line(line) {
            Ok(v) => "ok ${format_fixed_6(v)}"
            Err(e) => "error ${code.error_tag(e)}"
        }
        $out_lines = List.append($out_lines, res_line)
    }

    Stdout.line!(Str.join_with($out_lines, "\n"))
}

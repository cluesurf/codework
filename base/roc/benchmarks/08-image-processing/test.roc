app [main!] {
    pf: platform "https://github.com/roc-lang/basic-cli/releases/download/0.28.1/7brgwR8YUqfeGrkdfF1V4GPPN7DnP7ftqub9KcrTEZtr.tar.zst",
}

import pf.File
import pf.Stdout
import pf.Stderr
import pf.OsStr exposing [OsStr]
import Code

pad_left_zero : Str, U64 -> Str
pad_left_zero = |s, width| {
    var $out = s
    while List.len(Str.to_utf8($out)) < width {
        $out = "0${$out}"
    }
    $out
}

format_fixed_4 : F64 -> Str
format_fixed_4 = |value| {
    if Num.abs(value) < 1.0e-12 {
        "0.0000"
    } else {
        scaled = Num.round(Num.abs(value) * 10_000.0)
        whole = scaled // 10_000
        frac = scaled % 10_000
        "${Num.to_str(whole)}.${pad_left_zero(Num.to_str(frac), 4)}"
    }
}

main! : List(OsStr) => Try({}, _)
main! = |args| {
    (input_path, output_path, out_w, out_h) = match args {
        [a0, a1, a2, a3, ..] => {
            w = Str.to_u64(OsStr.display(a2))?
            h = Str.to_u64(OsStr.display(a3))?
            if w == 0 || h == 0 {
                return Err(Exit(1, "invalid dimensions"))
            }
            (OsStr.display(a0), OsStr.display(a1), w, h)
        }
        _ => {
            Stderr.line!("Usage: main <input_ppm> <output_pgm> <out_width> <out_height> [workers]")?
            return Err(Exit(1, "invalid arguments"))
        }
    }

    raw = File.read_bytes!(input_path)?
    (in_w, in_h, offset) = Code.parse_p6_header(raw) ? |_| Exit(1, "invalid P6 PPM")
    in_count = in_w * in_h
    if offset + in_count * 3 > List.len(raw) {
        return Err(Exit(1, "truncated P6 payload"))
    }

    result = Code.process_image(raw, in_w, in_h, offset, out_w, out_h)
    File.write_bytes!(output_path, result.pgm_bytes)?

    Stdout.line!("dimensions ${Num.to_str(out_w)}x${Num.to_str(out_h)} min ${Num.to_str(result.min_byte)} max ${Num.to_str(result.max_byte)} mean ${format_fixed_4(result.mean)} sum ${Num.to_str(result.pixel_sum)}")
}

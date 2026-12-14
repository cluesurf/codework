app [main!] {
    pf: platform "https://github.com/roc-lang/basic-cli/releases/download/0.28.1/7brgwR8YUqfeGrkdfF1V4GPPN7DnP7ftqub9KcrTEZtr.tar.zst",
}

import pf.File
import pf.Stdout
import pf.Stderr
import pf.OsStr exposing [OsStr]

clamp_i64 : I64, I64, I64 -> I64
clamp_i64 = |v, lo, hi| {
    if v < lo { lo } else if v > hi { hi } else { v }
}

is_pnm_ws : U8 -> Bool
is_pnm_ws = |b| b == 32 || b == 9 || b == 10 || b == 13

parse_p6_header : List(U8) -> Try((U64, U64, U64), Str)
parse_p6_header = |bytes| {
    len = List.len(bytes)
    var $i : U64 = 0
    var $tokens : List(Str) = []
    while List.len($tokens) < 4 && $i < len {
        while $i < len && is_pnm_ws(Result.with_default(List.get(bytes, $i), 0)) {
            $i = $i + 1
        }
        if $i < len && Result.with_default(List.get(bytes, $i), 0) == 35 {
            while $i < len && Result.with_default(List.get(bytes, $i), 0) != 10 {
                $i = $i + 1
            }
            continue
        }
        start = $i
        while $i < len {
            b = Result.with_default(List.get(bytes, $i), 0)
            if is_pnm_ws(b) || b == 35 {
                break
            }
            $i = $i + 1
        }
        if $i > start {
            tok = Result.with_default(Str.from_utf8(List.sublist(bytes, { start, len: $i - start })), "")
            $tokens = List.append($tokens, tok)
        }
    }

    match $tokens {
        ["P6", w_str, h_str, max_str] => {
            w = Str.to_u64(w_str) ? |_| "invalid width"
            h = Str.to_u64(h_str) ? |_| "invalid height"
            max_val = Str.to_u64(max_str) ? |_| "invalid maxval"
            if w > 0 && h > 0 && max_val == 255 {
                Ok((w, h, $i + 1))
            } else {
                Err("invalid P6 parameters")
            }
        }
        _ => Err("invalid P6 header")
    }
}

gauss_weight : I64 -> F64
gauss_weight = |offset| {
    match offset {
        -2 | 2 => 1.0
        -1 | 1 => 4.0
        _ => 6.0
    }
}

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
    (in_w, in_h, offset) = parse_p6_header(raw) ? |_| Exit(1, "invalid P6 PPM")
    in_count = in_w * in_h
    if offset + in_count * 3 > List.len(raw) {
        return Err(Exit(1, "truncated P6 payload"))
    }

    var $gray = List.repeat(0.0f64, in_count)
    var $gi : U64 = 0
    while $gi < in_count {
        p = offset + $gi * 3
        r = Num.to_f64(Result.with_default(List.get(raw, p), 0))
        g = Num.to_f64(Result.with_default(List.get(raw, p + 1), 0))
        b = Num.to_f64(Result.with_default(List.get(raw, p + 2), 0))
        $gray = List.set($gray, $gi, 0.299 * r + 0.587 * g + 0.114 * b)
        $gi = $gi + 1
    }

    out_count = out_w * out_h
    var $resized = List.repeat(0.0f64, out_count)
    var $dy : U64 = 0
    while $dy < out_h {
        sy = if out_h > 1 { Num.to_f64($dy * (in_h - 1)) / Num.to_f64(out_h - 1) } else { 0.0 }
        y0 = Num.to_u64(Num.floor(sy))
        y1 = if y0 + 1 < in_h - 1 { y0 + 1 } else { in_h - 1 }
        fy = sy - Num.to_f64(y0)
        one_minus_fy = 1.0 - fy
        row_y0 = y0 * in_w
        row_y1 = y1 * in_w
        out_row = $dy * out_w

        var $dx : U64 = 0
        while $dx < out_w {
            sx = if out_w > 1 { Num.to_f64($dx * (in_w - 1)) / Num.to_f64(out_w - 1) } else { 0.0 }
            x0 = Num.to_u64(Num.floor(sx))
            x1 = if x0 + 1 < in_w - 1 { x0 + 1 } else { in_w - 1 }
            fx = sx - Num.to_f64(x0)
            one_minus_fx = 1.0 - fx
            v00 = Result.with_default(List.get($gray, row_y0 + x0), 0.0)
            v10 = Result.with_default(List.get($gray, row_y0 + x1), 0.0)
            v01 = Result.with_default(List.get($gray, row_y1 + x0), 0.0)
            v11 = Result.with_default(List.get($gray, row_y1 + x1), 0.0)
            blended =
                one_minus_fx * one_minus_fy * v00 +
                fx * one_minus_fy * v10 +
                one_minus_fx * fy * v01 +
                fx * fy * v11
            $resized = List.set($resized, out_row + $dx, blended)
            $dx = $dx + 1
        }
        $dy = $dy + 1
    }

    max_x = Num.to_i64(out_w) - 1
    max_y = Num.to_i64(out_h) - 1
    var $blurred = List.repeat(0.0f64, out_count)
    var $by : U64 = 0
    while $by < out_h {
        out_row = $by * out_w
        var $bx : U64 = 0
        while $bx < out_w {
            var $acc = 0.0f64
            var $ky : I64 = -2
            while $ky <= 2 {
                sy = Num.to_u64(clamp_i64(Num.to_i64($by) + $ky, 0, max_y)) * out_w
                wy = gauss_weight($ky)
                var $kx : I64 = -2
                while $kx <= 2 {
                    sx = Num.to_u64(clamp_i64(Num.to_i64($bx) + $kx, 0, max_x))
                    px = Result.with_default(List.get($resized, sy + sx), 0.0)
                    $acc = $acc + px * wy * gauss_weight($kx)
                    $kx = $kx + 1
                }
                $ky = $ky + 1
            }
            $blurred = List.set($blurred, out_row + $bx, $acc / 256.0)
            $bx = $bx + 1
        }
        $by = $by + 1
    }

    var $edges = List.repeat(0.0f64, out_count)
    var $min_v = 1.0e308f64
    var $max_v = -1.0e308f64
    var $ey : U64 = 0
    while $ey < out_h {
        ym1 = Num.to_u64(clamp_i64(Num.to_i64($ey) - 1, 0, max_y)) * out_w
        y0 = $ey * out_w
        yp1 = Num.to_u64(clamp_i64(Num.to_i64($ey) + 1, 0, max_y)) * out_w
        var $ex : U64 = 0
        while $ex < out_w {
            xm1 = Num.to_u64(clamp_i64(Num.to_i64($ex) - 1, 0, max_x))
            xp1 = Num.to_u64(clamp_i64(Num.to_i64($ex) + 1, 0, max_x))
            p00 = Result.with_default(List.get($blurred, ym1 + xm1), 0.0)
            p10 = Result.with_default(List.get($blurred, ym1 + $ex), 0.0)
            p20 = Result.with_default(List.get($blurred, ym1 + xp1), 0.0)
            p01 = Result.with_default(List.get($blurred, y0 + xm1), 0.0)
            p21 = Result.with_default(List.get($blurred, y0 + xp1), 0.0)
            p02 = Result.with_default(List.get($blurred, yp1 + xm1), 0.0)
            p12 = Result.with_default(List.get($blurred, yp1 + $ex), 0.0)
            p22 = Result.with_default(List.get($blurred, yp1 + xp1), 0.0)

            gx = -p00 + p20 - 2.0 * p01 + 2.0 * p21 - p02 + p22
            gy = -p00 - 2.0 * p10 - p20 + p02 + 2.0 * p12 + p22
            mag = Num.sqrt(gx * gx + gy * gy)
            $edges = List.set($edges, y0 + $ex, mag)
            if mag < $min_v { $min_v = mag }
            if mag > $max_v { $max_v = mag }
            $ex = $ex + 1
        }
        $ey = $ey + 1
    }

    span = $max_v - $min_v
    var $pixels : List(U8) = []
    var $min_byte : U64 = 255
    var $max_byte : U64 = 0
    var $pixel_sum : U64 = 0
    for mag in $edges {
        val_i = if span < 1.0e-12 {
            0i64
        } else {
            clamp_i64(Num.floor((mag - $min_v) * 255.0 / span + 0.5), 0, 255)
        }
        val_u = Num.to_u64(val_i)
        $pixels = List.append($pixels, Num.to_u8(val_i))
        if val_u < $min_byte { $min_byte = val_u }
        if val_u > $max_byte { $max_byte = val_u }
        $pixel_sum = $pixel_sum + val_u
    }

    header = Str.to_utf8("P5\n${Num.to_str(out_w)} ${Num.to_str(out_h)}\n255\n")
    pgm_bytes = List.concat(header, $pixels)
    File.write_bytes!(output_path, pgm_bytes)?

    mean = Num.to_f64($pixel_sum) / Num.to_f64(out_count)
    Stdout.line!("dimensions ${Num.to_str(out_w)}x${Num.to_str(out_h)} min ${Num.to_str($min_byte)} max ${Num.to_str($max_byte)} mean ${format_fixed_4(mean)} sum ${Num.to_str($pixel_sum)}")
}

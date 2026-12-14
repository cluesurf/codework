from std.sys import argv
from std.collections import List
from std.math import floor
from std.memory import Span
from code import process_image


fn format_fixed(value: Float64, decimals: Int) -> String:
    var neg = value < 0.0
    var mag = -value if neg else value
    var scale = 1
    for _ in range(decimals):
        scale *= 10

    var int_part_f = floor(mag)
    var int_part = Int(int_part_f)
    var frac_part = Int(floor((mag - int_part_f) * Float64(scale) + 0.5))
    if frac_part >= scale:
        frac_part -= scale
        int_part += 1

    if int_part == 0 and frac_part == 0:
        neg = False

    var frac_str = String(frac_part)
    while len(frac_str) < decimals:
        frac_str = "0" + frac_str

    var prefix = "-" if neg else ""
    return prefix + String(int_part) + "." + frac_str


fn main() raises:
    var args = argv()
    if len(args) < 5:
        raise Error(
            "Usage: program <input_ppm> <output_pgm> <out_width> <out_height> [workers]"
        )

    var input_path = String(args[1])
    var output_path = String(args[2])
    var out_w = atol(args[3])
    var out_h = atol(args[4])
    var workers = 1
    if len(args) > 5:
        workers = atol(args[5])
    if workers < 1:
        workers = 1

    var raw: List[UInt8]
    with open(input_path, "r") as handle:
        raw = handle.read_bytes()

    var result = process_image(raw, out_w, out_h, workers)

    with open(output_path, "w") as out_handle:
        out_handle.write_bytes(Span(result.pgm_bytes))

    print(
        "dimensions "
        + String(out_w)
        + "x"
        + String(out_h)
        + " min "
        + String(result.min_byte)
        + " max "
        + String(result.max_byte)
        + " mean "
        + format_fixed(result.mean, 4)
        + " sum "
        + String(result.pixel_sum)
    )

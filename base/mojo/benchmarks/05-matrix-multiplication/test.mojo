from std.sys import argv
from std.collections import List
from std.memory import UnsafePointer
from std.math import floor
from code import matmul_and_summarize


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
    if len(args) < 2:
        raise Error("Usage: program <input_file>")

    var file_path = String(args[1])
    var content: String
    with open(file_path, "r") as handle:
        content = handle.read()

    var tokens = content.split()
    var clean_tokens = List[String]()
    for i in range(len(tokens)):
        var tok = String(tokens[i])
        if len(tok) > 0:
            clean_tokens.append(tok)

    var n = atol(clean_tokens[0])
    var count = n * n

    var a = UnsafePointer[Float64].alloc(count)
    var b = UnsafePointer[Float64].alloc(count)

    for i in range(count):
        a[i] = atof(clean_tokens[1 + i])
        b[i] = atof(clean_tokens[1 + count + i])

    var summary = matmul_and_summarize(n, a, b)

    a.free()
    b.free()

    print("size " + String(n))
    print("trace " + format_fixed(summary.trace, 6))
    print("sum " + format_fixed(summary.total_sum, 6))
    print(
        "corners "
        + format_fixed(summary.c00, 6)
        + " "
        + format_fixed(summary.cmid, 6)
        + " "
        + format_fixed(summary.clast, 6)
    )

from std.sys import argv
from std.collections import List
from std.memory import UnsafePointer
from std.math import floor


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
    var c = UnsafePointer[Float64].alloc(count)

    for i in range(count):
        a[i] = atof(clean_tokens[1 + i])
        b[i] = atof(clean_tokens[1 + count + i])
        c[i] = 0.0

    for i in range(n):
        var i_row = i * n
        for k in range(n):
            var aik = a[i_row + k]
            var k_row = k * n
            for j in range(n):
                c[i_row + j] += aik * b[k_row + j]

    var trace: Float64 = 0.0
    for i in range(n):
        trace += c[i * n + i]

    var total_sum: Float64 = 0.0
    for i in range(count):
        total_sum += c[i]

    var mid = n // 2
    var c00 = c[0]
    var cmid = c[mid * n + mid]
    var clast = c[count - 1]

    a.free()
    b.free()
    c.free()

    print("size " + String(n))
    print("trace " + format_fixed(trace, 6))
    print("sum " + format_fixed(total_sum, 6))
    print(
        "corners "
        + format_fixed(c00, 6)
        + " "
        + format_fixed(cmid, 6)
        + " "
        + format_fixed(clast, 6)
    )

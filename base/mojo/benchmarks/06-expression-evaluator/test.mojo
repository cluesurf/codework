from std.sys import argv
from std.collections import List
from std.math import floor
from code import EnvBinding, eval_line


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

    var lines = content.split("\n")
    var out = String()
    var env = List[EnvBinding]()

    for i in range(len(lines)):
        var line = String(lines[i].strip())
        if len(line) == 0 or line.startswith("#"):
            continue
        var eres = eval_line(line, env)
        if eres.ok:
            out += "ok " + format_fixed(eres.value, 6) + "\n"
        else:
            out += "error " + eres.err_tag + "\n"

    if len(out) > 0:
        print(out, end="")

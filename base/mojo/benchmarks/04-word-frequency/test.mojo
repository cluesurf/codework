from std.sys import argv
from std.collections import List
from code import count_words


fn main() raises:
    var args = argv()
    if len(args) < 2:
        raise Error("Usage: program <input_file> [top_n]")

    var file_path = String(args[1])
    var top_n = 10
    if len(args) > 2:
        top_n = atol(args[2])
        if top_n < 0:
            top_n = 0

    var data: List[UInt8]
    with open(file_path, "r") as handle:
        data = handle.read_bytes()

    var result = count_words(data)
    var limit = top_n if top_n < len(result.entries) else len(result.entries)
    var out = String()
    for i in range(limit):
        out += result.entries[i].word + " " + String(result.entries[i].count) + "\n"
    out += "total " + String(result.total) + " unique " + String(result.unique)
    print(out)

import sys

script_path = sys.argv[0]
slash = script_path.rfind("/")
if slash >= 0:
    sys.path.insert(0, script_path[:slash])
else:
    sys.path.insert(0, ".")

import code


def main():
    args = sys.argv[1:]
    positional = []
    iterations = 1
    index = 0
    while index < len(args):
        if args[index] == "--iterations" and index + 1 < len(args):
            iterations = max(1, int(args[index + 1]))
            index += 2
        else:
            positional.append(args[index])
            index += 1

    input_path = positional[0]
    output_path = positional[1]
    out_w = int(positional[2])
    out_h = int(positional[3])

    with open(input_path, "rb") as handle:
        raw = handle.read()

    result = None
    for _ in range(iterations):
        result = code.process_image(raw, out_w, out_h)

    pgm_bytes, min_byte, max_byte, mean, total = result
    with open(output_path, "wb") as out_handle:
        out_handle.write(pgm_bytes)

    print("dimensions %dx%d min %d max %d mean %.4f sum %d" % (out_w, out_h, min_byte, max_byte, mean, total))


main()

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
    top_n = int(positional[1]) if len(positional) > 1 else 10
    with open(input_path, "rb") as handle:
        raw = handle.read()

    lines = []
    for _ in range(iterations):
        lines = code.count_words(raw, top_n)
    for line in lines:
        print(line)


main()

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
    iterations = 1
    index = 0
    while index < len(args):
        if args[index] == "--iterations" and index + 1 < len(args):
            iterations = max(1, int(args[index + 1]))
            index += 2
        else:
            index += 1

    result = ""
    for _ in range(iterations):
        result = code.greet()
    print(result)


main()

from collections import Counter
import re
import sys

WORD_PATTERN = re.compile(rb"[a-z]+")


def main() -> None:
    if len(sys.argv) < 2:
        sys.stderr.write("Usage: main.py <input_file> [top_n]\n")
        sys.exit(1)

    file_path = sys.argv[1]
    top_n = max(0, int(sys.argv[2])) if len(sys.argv) > 2 else 10

    with open(file_path, "rb") as handle:
        raw = handle.read()

    words = WORD_PATTERN.findall(raw.lower())
    counts = Counter(words)
    total = len(words)

    entries = sorted(counts.items(), key=lambda item: (-item[1], item[0]))
    lines = [f"{word.decode('ascii')} {count}" for word, count in entries[:top_n]]
    lines.append(f"total {total} unique {len(counts)}")
    sys.stdout.write("\n".join(lines) + "\n")


if __name__ == "__main__":
    main()

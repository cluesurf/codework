import math
import sys


def main() -> None:
    limit = int(sys.argv[1]) if len(sys.argv) > 1 else 1000000
    if limit < 2:
        print("0 0 0")
        return

    is_prime = bytearray(b"\x01") * (limit + 1)
    is_prime[0] = 0
    is_prime[1] = 0

    root = math.isqrt(limit)
    for p in range(2, root + 1):
        if is_prime[p]:
            start = p * p
            step_count = ((limit - start) // p) + 1
            is_prime[start : limit + 1 : p] = bytes(step_count)

    count = 0
    last_prime = 0
    total = 0
    for i in range(2, limit + 1):
        if is_prime[i]:
            count += 1
            last_prime = i
            total += i

    print(f"{count} {last_prime} {total}")


if __name__ == "__main__":
    main()

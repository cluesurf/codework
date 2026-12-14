# Bazel Starlark statically rejects `while` loops and recursion before execution,
# guaranteeing every loop iterates over a finite sequence.
def scan_header(header):
    limit = len(header) if len(header) < 8 else 8
    checksum = 0
    for idx in range(limit):
        checksum = (checksum + header[idx]) & 0xFF
    return checksum

print(scan_header([10, 20, 30, 40, 50, 60, 70, 80, 90]))  # 104

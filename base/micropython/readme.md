# MicroPython

MicroPython is a compact, Python 3 compatible bytecode compiler and runtime designed for microcontrollers and resource-constrained environments. It implements mark-and-sweep garbage collection, arbitrary-precision integers, and a reduced standard library subset without CPython C extensions or dynamic `importlib` machinery.

## Implementation notes

- Implements seven core benchmarks (`01-hello-world` through `06-expression-evaluator` plus `08-image-processing`) targeting the standalone `micropython` unix port with zero third-party packages.
- Each benchmark loads `code.py` from the script directory via `sys.path.insert(0, ...)` rather than CPython `importlib.util` or `os.path`.
- `02-prime-sieve` uses a compact `bytearray` sieve. `05-matrix-multiplication` and `08-image-processing` use `array.array('d', ...)` dense double-precision buffers. `06-expression-evaluator` avoids `re.fullmatch` and uses explicit ASCII character scans for full MicroPython portability.

## Omitted benchmarks and trade-offs

`07-concurrent-tasks` is omitted because standard MicroPython is single-threaded and ships without CPython `concurrent.futures` or `urllib.request` HTTP client pooling. Mark-and-sweep GC pauses and compact heap limits are also visible on deep recursive allocations in `03-binary-trees`.

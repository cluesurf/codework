# VBA

Visual Basic for Applications (VBA) is a single-threaded, COM-based procedural and object scripting language embedded inside Microsoft Office hosts and compatible Basic runtimes such as LibreOffice Basic (`Option VBASupport 1`). It uses p-code bytecode compilation, deterministic COM reference counting, and explicit variable declarations via `Option Explicit`.

## Implementation notes

- Implements six applicable core benchmarks (`01-hello-world` through `06-expression-evaluator`) using pure VBA syntax (`Attribute VB_Name`, `Option Explicit`, standard `Byte`, `Long`, `Double`, `Variant`/`Decimal`, and `Collection` types) with zero external COM libraries.
- Each benchmark separates pure algorithm functions in `code.bas` (`Code` module) from the host driver and argument harness in `test.bas` (`TestHarness` module).
- `02-prime-sieve` accumulates sums in `Decimal` (`CDec`) to remain exact past 32-bit `Long` limits. `03-binary-trees` allocates `Collection` nodes on the COM heap to exercise reference counting directly.

## Omitted benchmarks and trade-offs

`07-concurrent-tasks` and `08-image-processing` are omitted because VBA executes inside a single-threaded COM apartment without native multithreaded HTTP sockets or standard CLI binary pipeline I/O. Automated verification requires a VBA-compatible macro host rather than a standalone POSIX shell binary.

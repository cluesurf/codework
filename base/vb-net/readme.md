# Visual Basic .NET

Visual Basic .NET is a statically typed, object-oriented language compiled to Common Intermediate Language (CIL) for the .NET runtime. It executes on the .NET tiered JIT compiler, generational garbage collector, and standard base class library using case-insensitive keyword syntax with explicit `Option Strict On` and `Option Explicit On` type enforcement.

## Implementation notes

- All eight shared benchmarks target `.NET 9.0` via `dotnet build -c Release` with zero third-party packages.
- Each benchmark isolates pure algorithm routines in `code.vb` (`Public Module Code`) and CLI argument parsing, fixture loading, and `--iterations` loops in `test.vb` (`Public Module TestHarness`), compiled together via `program.vbproj`.
- `02-prime-sieve` uses a dense `Byte()` buffer and 64-bit `Long` accumulation.
- `03-binary-trees` allocates immutable `TreeNode` class instances on the managed heap to exercise generational garbage collection.
- `04-word-frequency` scans raw bytes with `StringComparer.Ordinal` dictionary lookups and deterministic ordinal tie-breaking.
- `05-matrix-multiplication` uses flat row-major `Double()` arrays with `i-k-j` traversal and invariant 6-decimal formatting.
- `07-concurrent-tasks` uses `HttpClient`, `SemaphoreSlim`, and per-job `CancellationTokenSource` deadlines.
- `08-image-processing` applies row-tiled `Parallel.For` execution whenever `workers > 1`.

## Trade-offs

Visual Basic .NET incurs standard .NET runtime startup and JIT warmup latency on short-lived processes. Language feature evolution on .NET prioritizes C# for newer low-level constructs such as `ref struct` spans and pattern-matching expressions.

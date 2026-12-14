# Visual Basic .NET

Visual Basic .NET is a statically typed, object-oriented language compiled to Common Intermediate Language (CIL) for the .NET runtime. It executes on the same tiered JIT compiler, generational garbage collector, and base class library as C#, using case-insensitive syntax with explicit `Option Strict On` and `Option Explicit On` enforcement.

## Implementation notes

- All eight core benchmarks target `.NET 9.0` via `dotnet build -c Release` with zero third-party NuGet packages.
- Each benchmark isolates pure logic in `code.vb` (`Module Code`) and CLI parsing plus iteration handling in `test.vb` (`Module TestHarness`), wired together through `program.vbproj`.
- `02-prime-sieve` uses a contiguous `Byte()` buffer and 64-bit `Long` accumulation. `05-matrix-multiplication` uses flat `Double()` row-major arrays with `i-k-j` traversal.
- `07-concurrent-tasks` uses `HttpClient`, `SemaphoreSlim`, and `CancellationTokenSource` per-job deadlines. `08-image-processing` uses `Parallel.For` for optional row-tiled concurrency when `workers > 1`.

## Trade-offs

VB.NET incurs standard .NET runtime startup and JIT warmup overhead on short processes, and language evolution in modern .NET prioritizes C# for newer low-level features such as `ref struct` spans and pattern-matching expressions.

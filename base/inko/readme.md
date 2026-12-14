# Inko

Inko is a statically typed, single-ownership concurrent programming language compiled natively via LLVM. Memory safety is enforced deterministically without tracing garbage collection or explicit lifetime annotations, and concurrency uses isolated preemptively scheduled actor processes (`class async`) communicating through channels and typed messages.

## Implementation notes

- Implements all eight general-purpose benchmarks (`01-hello-world` through `08-image-processing`) with pure algorithms in `code.inko` and CLI entrypoints in `test.inko`.
- `02-prime-sieve` allocates a dense `ByteArray` for composite marking and accumulates 64-bit `Int` sums directly without heap boxing.
- `03-binary-trees` and `06-expression-evaluator` use single-ownership recursive `enum` types (`TreeNode`, `Expression`) with exhaustive `match` dispatch and `Result` error propagation.
- `07-concurrent-tasks` spawns bounded `class async` worker processes connected by `std.sync.Channel` and issues TCP HTTP/1.1 requests with socket deadlines via `std.net.socket.TcpClient`.
- `08-image-processing` reads binary `P6` PPM and writes `P5` PGM through `std.fs.file` and `ByteArray`.

## Trade-offs

Single ownership eliminates GC pause times and data races without Rust-style borrow lifetimes, while runtime reference-count checks on borrows and strict process isolation require message copying or `recover` transfers across actors.

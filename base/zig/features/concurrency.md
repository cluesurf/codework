# Zig Concurrency

Processes actors channels async tasks transactions and distribution.

## Threads

- Feature slug: `threads`
- Support: library

Create independently scheduled execution streams sharing memory.

## Structured concurrency

- Feature slug: `structured-concurrency`
- Support: unsupported
- Reference: https://ziglang.org/documentation/master/

Explicit OS threads and manual event loops while async I/O is redesigned.

```rust
const thread = try std.Thread.spawn(.{}, worker, .{});
thread.join();
```

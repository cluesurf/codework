# Objective-C

Objective-C adds Smalltalk-inspired dynamic messaging and object runtime semantics onto C, compiled natively via Clang with Automatic Reference Counting (`-fobjc-arc`) and the `Foundation` framework.

## Implementation notes

- Compiled ahead of time with `clang -O3 -fobjc-arc -framework Foundation`.
- Memory management exercises ARC objects and `@autoreleasepool` scopes alongside flat C buffers for dense numerical stages.
- Concurrency uses Grand Central Dispatch (`dispatch_group_t`, `dispatch_get_global_queue`) with bounded worker blocks.
- Networking uses POSIX sockets with explicit monotonic deadlines for deterministic per-job timeouts.

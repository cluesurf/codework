# Ada

Ada is a statically typed, compiled systems language with built-in tasking, protected objects, range-checked numeric types, and deterministic resource management.

## Implementation notes

- Compiled ahead of time with `gnatmake -O3`.
- Memory management uses explicit `Ada.Unchecked_Deallocation` for recursive tree nodes and heap-allocated dense buffers.
- Concurrency uses native Ada `task` types and `protected` queues for bounded worker pools and row-tiled image stages.
- Networking uses `GNAT.Sockets` with monotonic `Ada.Real_Time` deadlines for per-job timeouts.

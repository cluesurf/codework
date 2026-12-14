# Haxe

Haxe is a statically typed, garbage-collected programming language that compiles one shared codebase to multiple native and managed targets, including C++ via `hxcpp`, the HashLink virtual machine, direct JVM bytecode, JavaScript on Node.js, and the Neko virtual machine.

## Implementation notes

- All eight benchmarks share one `Code.hx` and `Test.hx` pair per workload and compile with `-D analyzer-optimize` across five declared configurations (`cpp`, `hashlink`, `jvm`, `javascript`, and `neko`), defaulting to `cpp`.
- `02-prime-sieve` stores prime flags in a contiguous `haxe.io.Bytes` buffer and accumulates the prime sum in `haxe.Int64` so 31-bit integer targets such as Neko and 32-bit targets stay exact without overflow.
- `05-matrix-multiplication` and `08-image-processing` use explicitly initialized `haxe.ds.Vector<Float>` buffers for dense floating-point arrays and fixed-decimal string formatting that avoids scientific notation across targets.
- `06-expression-evaluator` models the syntax tree with a Haxe algebraic `enum` and evaluates nodes with exhaustive `switch` pattern matching and typed `haxe.Exception` errors.
- `07-concurrent-tasks` runs a bounded `sys.thread.Thread` worker pool over `sys.net.Socket` with explicit per-job socket timeouts on `cpp`, `hashlink`, `jvm`, and `neko`, and switches via `#if js` to a bounded asynchronous Node.js `http` worker pool on the JavaScript target.

## Trade-offs

One codebase can target native binaries, bytecode virtual machines, and JavaScript without rewriting algorithms, though portable code must handle target differences such as Neko's 31-bit `Int`, explicit initialization of `Vector<Float>` on dynamic targets, and `#if js` guards around `sys` filesystem and threading APIs.

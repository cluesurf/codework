# GDScript

GDScript is a dynamically and optionally statically typed scripting language integrated with the Godot 4 engine. It compiles source files to bytecode executed by the engine virtual machine, uses automatic reference counting for `RefCounted` objects, and provides packed typed arrays (`PackedByteArray`, `PackedFloat64Array`) backed by contiguous native memory.

## Implementation notes

- All eight core benchmarks run in headless mode using `godot --headless --quiet --script` with zero external add-ons.
- Each benchmark separates pure algorithm functions in `code.gd` from the `SceneTree` command-line harness in `test.gd`, reading positional arguments via `OS.get_cmdline_user_args()`.
- `02-prime-sieve` uses `PackedByteArray` and 64-bit signed `int` accumulation. `03-binary-trees` allocates recursive `RefCounted` node objects to exercise reference counting directly.
- `05-matrix-multiplication` and `08-image-processing` use contiguous `PackedFloat64Array` buffers with row-major indexing. `07-concurrent-tasks` uses a bounded `Thread` worker pool with `StreamPeerTCP` non-blocking sockets and per-job deadlines.

## Trade-offs

GDScript bytecode execution is slower than ahead-of-time native languages on tight scalar loops, and headless invocations carry full Godot engine initialization overhead. Standard synchronous HTTP clients are oriented toward scene-loop `HTTPRequest` nodes rather than standalone scripts, so concurrent socket polling requires explicit `StreamPeerTCP` handling.

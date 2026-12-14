# eBPF

eBPF (extended Berkeley Packet Filter) is a 64-bit register-based virtual instruction set executed inside the Linux kernel (and userspace runtimes) after static verification and JIT compilation. It provides ten general-purpose 64-bit registers (`r0` return value, `r1` through `r5` arguments, `r6` through `r9` callee-saved), a read-only frame pointer `r10`, and a fixed 512-byte stack frame.

## Implementation notes

- Each benchmark keeps a BPF subprogram in `code.s` (using only caller-saved registers `r0` through `r5`) included into a kernel-loadable ELF program in `test.s` with a `GPL` license section, assembled via `clang -target bpf` and verified with `bpftool`.
- `01-hello-world` writes the 14 bytes of `"Hello, world!\n"` into a stack buffer passed via `r1`, returns `14`, and verifies length and boundary bytes.
- `02-prime-sieve` bounds `limit <= 100` to fit inside the 512-byte eBPF stack budget, counts primes up to `100`, and verifies `25`.
- `03-dot-product` initializes two eight-element 64-bit stack arrays, invokes `dot_product` with explicit bounds (`length <= 8`), and verifies `2040`.

## Trade-offs

- Mandatory static verification guarantees memory bounds and loop termination before JIT execution in kernel space, while strict stack size limits (512 bytes), bounded loop checks, and restricted pointer arithmetic cap general-purpose computation.

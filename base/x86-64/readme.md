# x86-64

x86-64 (AMD64) extends the x86 instruction set to 64-bit virtual addressing with sixteen 64-bit general-purpose registers, RIP-relative addressing, and register-based parameter passing under the System V AMD64 ABI.

## Implementation notes

- Each benchmark keeps pure leaf subroutines in `code.s` following System V AMD64 register conventions (`rdi`, `rsi`, `rdx` inputs and `rax` return) and places the Linux `syscall` test harness in `test.s`.
- `01-hello-world` returns the RIP-relative message address in `rax` and byte count `14` in `rdx`, then writes `Hello, world!` to file descriptor `1`.
- `02-prime-sieve` runs a byte-array Sieve of Eratosthenes for `0..1000` using caller-saved registers with zero stack spills and verifies the count `168`.
- `03-dot-product` accumulates the 64-bit integer inner product of two eight-element arrays and verifies the result `2040`.

## Trade-offs

- Sixteen general-purpose registers and RIP-relative addressing eliminate most stack traffic in leaf routines compared to 32-bit x86, while variable-length REX-prefixed encodings and asymmetric legacy instructions such as `div` remain part of the ISA.

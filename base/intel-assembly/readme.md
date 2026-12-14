# Intel assembly syntax

Intel assembly syntax is the vendor x86 and x86-64 notation used across official Intel and AMD architecture manuals, Windows tooling, NASM, FASM, MASM, and modern disassemblers. It places destination operands before sources, uses bare register names and undecorated immediates, writes memory operands as bracketed `[base + index*scale + displacement]` expressions, and qualifies ambiguous memory widths with `byte ptr`, `dword ptr`, and `qword ptr`.

## Implementation notes

- Each benchmark activates `.intel_syntax noprefix` under GNU Assembler, placing pure System V AMD64 leaf subroutines in `code.s` and the Linux `syscall` verification harness in `test.s`.
- `01-hello-world` computes `lea rax, [rip + hello_bytes]` with length `14` and writes `Hello, world!` to standard output.
- `02-prime-sieve` runs a byte-array Sieve of Eratosthenes over `0..1000` using explicit `byte ptr [rdi + rcx]` memory qualifiers and verifies `168`.
- `03-dot-product` loads 64-bit elements through `qword ptr [rdi + rcx*8]` and `qword ptr [rsi + rcx*8]` into `imul` and `add`, verifying `2040`.

## Trade-offs

- Expression-style bracketed addressing and destination-first assignment mirror CPU reference manuals and higher-level languages, while immediate-to-memory stores require explicit `ptr` width qualifiers that AT&T mnemonic suffixes encode implicitly.

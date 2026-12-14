# AT&T assembly syntax

AT&T assembly syntax is the Unix-originated x86 and x86-64 notation used by default in GNU Assembler and GCC inline assembly. It places source operands before destinations, prefixes registers with `%` and immediates with `$`, encodes operand widths directly on mnemonics (`b`, `w`, `l`, `q`), and writes memory addresses as `displacement(base,index,scale)`.

## Implementation notes

- Each benchmark selects `.att_syntax` explicitly, places System V AMD64 leaf subroutines with full width suffixes in `code.s`, and puts the Linux `syscall` verification harness in `test.s`.
- `01-hello-world` loads `hello_bytes(%rip)` into `%rax` with `leaq` and length `$14` into `%edx`, then prints `Hello, world!`.
- `02-prime-sieve` runs a byte-array Sieve of Eratosthenes over `0..1000` using indexed `(%rdi,%rcx,1)` addressing and `movzbl`, verifying `168`.
- `03-dot-product` loads 64-bit elements through `(%rdi,%rcx,8)` and `(%rsi,%rcx,8)` into `imulq` and `addq`, verifying `2040`.

## Trade-offs

- Explicit mnemonic size suffixes and `%`/`$` sigils eliminate operand-width and address-versus-immediate ambiguity without `ptr` annotations, while reversing operand order relative to Intel and AMD CPU reference manuals.

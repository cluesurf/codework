# MASM

The Microsoft Macro Assembler (`ml64` for x64) is Microsoft's Intel-syntax assembler for Windows PE/COFF binaries. It uses structured `PROC`/`ENDP` procedure scoping, `OPTION CASEMAP:NONE` for case-sensitive Win32 symbols, explicit `BYTE PTR` and `QWORD PTR` operand size qualifiers, and the Windows x64 ABI (`rcx`, `rdx`, `r8`, `r9` arguments with a 32-byte caller shadow space).

## Implementation notes

- Each benchmark keeps pure volatile-register leaf procedures in `code.asm` (without `END`) included into a Windows console harness in `test.asm` calling `GetStdHandle`, `WriteFile`, and `ExitProcess` from `kernel32.lib`.
- `01-hello-world` returns the `hello_bytes` address in `rax` and length `14` in `edx`, then writes `Hello, world!` to the standard output handle.
- `02-prime-sieve` runs a byte-array Sieve of Eratosthenes over `0..1000` in `prime_sieve`, formats the count `168`, and exits `0` on match.
- `03-dot-product` computes the 64-bit inner product of two eight-element `QWORD` arrays in `dot_product`, prints `2040`, and verifies the result.

## Trade-offs

- Typed `PROC` blocks, explicit `PTR` size checking, and native MSVC/PDB integration match Windows systems development closely, while tying source directly to Microsoft's toolchain and Windows x64 calling conventions.

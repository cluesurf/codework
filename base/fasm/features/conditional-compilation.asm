format ELF64
public platform_sep

section '.rodata'
if defined WINDOWS
    sep_str db '\', 0
else
    sep_str db '/', 0
end if

section '.text' executable
platform_sep:
    lea rax, [sep_str]
    ret

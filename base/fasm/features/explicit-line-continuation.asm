format ELF64
public get_total

total = 10 + \
        20 + \
        30

section '.text' executable
get_total:
    mov eax, total                  ; evaluates to 60
    ret

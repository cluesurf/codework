format ELF64
public evaluate_max_macros

macro max_value dst, a, b {
    if (a) > (b)
        mov dst, (a)
    else
        mov dst, (b)
    end if
}

section '.text' executable
evaluate_max_macros:
    max_value eax, 10, 25           ; expands to mov eax, 25
    max_value edx, 3 + 4, 6         ; expands to mov edx, 7
    ret

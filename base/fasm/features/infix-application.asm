format ELF64
public check_divides

macro eval_infix dst, expr {
    match a =divides b, expr \{
        if (b mod a) = 0
            mov dst, 1
        else
            mov dst, 0
        end if
    \}
}

section '.text' executable
check_divides:
    eval_infix eax, 3 divides 12    ; 12 mod 3 == 0 -> returns 1
    ret

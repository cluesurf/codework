format ELF64
public sum_four

macro sum_all [val] {
    common
        xor rax, rax
    forward
        add rax, val
}

section '.text' executable
sum_four:
    sum_all 1, 2, 3, 4              ; expands to 4 add instructions -> 10
    ret

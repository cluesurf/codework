.extern apply_c_callback

.text
.globl add_integers
.type add_integers, @function
add_integers:
    lea (%edi,%esi,1), %eax
    ret

.globl call_via_c_abi
call_via_c_abi:
    lea add_integers(%rip), %rdi
    mov $19, %esi
    mov $23, %edx
    jmp apply_c_callback@PLT

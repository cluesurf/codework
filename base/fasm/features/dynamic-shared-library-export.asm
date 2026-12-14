format PE64 DLL
entry dll_entry

section '.text' code readable executable
dll_entry:
    mov eax, 1
    ret

; Windows x64 ABI: ecx = a, edx = b -> returns 42 for (6, 7)
multiply_values:
    mov eax, ecx
    imul eax, edx
    ret

section '.edata' export data readable
    dd 0, 0, 0, rva dll_name, 1, 1, 1
    dd rva addr_table, rva name_table, rva ord_table
addr_table dd rva multiply_values
name_table dd rva sym_name
ord_table  dw 0
dll_name   db 'mathlib.dll', 0
sym_name   db 'multiply_values', 0

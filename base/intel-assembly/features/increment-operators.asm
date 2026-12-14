; Postfix (before = counter++) and prefix (after = ++counter) via inc
increment_demo:
    mov ecx, 5                      ; counter = 5
    mov eax, ecx                    ; before = 5
    inc ecx                         ; counter = 6
    inc ecx                         ; counter = 7
    mov edx, ecx                    ; after = 7
    ret                             ; eax=5, edx=7, ecx=7

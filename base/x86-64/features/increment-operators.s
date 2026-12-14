section .text
    global increment_demo

; Stores before=5 (counter++), after=7 (++counter), counter=7
increment_demo:
    mov ecx, 5                  ; counter = 5
    mov eax, ecx                ; before = 5
    inc ecx                     ; counter -> 6
    mov [rdi], eax
    inc ecx                     ; counter -> 7
    mov [rsi], ecx              ; after = 7
    mov [rdx], ecx              ; final counter = 7
    ret

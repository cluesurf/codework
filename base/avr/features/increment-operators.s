; Postfix before = counter++ (5), prefix after = ++counter (7)
.text
.global inc_demo
inc_demo:
    ldi r16, 5          ; counter = 5
    mov r24, r16        ; before = 5
    inc r16             ; counter = 6
    inc r16             ; counter = 7
    mov r22, r16        ; after = 7
    mov r20, r16        ; final counter = 7
    ret

Function addAsm(ByVal a As ULongInt, ByVal b As ULongInt) As ULongInt
    Dim As ULongInt result = 0
    Asm
        mov rax, [a]
        add rax, [b]
        mov [result], rax
    End Asm
    Return result
End Function

Print addAsm(19ULL, 23ULL)

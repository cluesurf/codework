;redcode-94
        ORG     dispatch
opcode  DAT     #0,     #2      ; 1=add, 2=sub, 3=mul
result  DAT     #0,     #0
dispatch
        ADD.BA  opcode, ptr
ptr     JMP     @0              ; indexed jump into table
t1      DAT     #0,     L1-t1
t2      DAT     #0,     L2-t2
t3      DAT     #0,     L3-t3
L1      MOV.B   #1,     result  ; add
        JMP     done
L2      MOV.B   #2,     result  ; sub
        JMP     done
L3      MOV.B   #3,     result  ; mul
done    DAT     #0,     #0
        END

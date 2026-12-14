EnableExplicit

Procedure.q AddAsm(a.q, b.q)
  Protected result.q
  EnableASM
    MOV rax, a
    ADD rax, b
    MOV result, rax
  DisableASM
  ProcedureReturn result
EndProcedure

Debug AddAsm(20, 22)

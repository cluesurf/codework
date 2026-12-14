' QB64 compiles its own BASIC source tree (source/qb64.bas)
Option _Explicit

Dim s1 As Long, s2 As Long, same As Long
s1 = Shell("./qb64_stage1 -x source/qb64.bas -o qb64_stage2")
s2 = Shell("./qb64_stage2 -x source/qb64.bas -o qb64_stage3")
same = Shell("cmp -s qb64_stage2 qb64_stage3")
Print "stage1="; s1; "stage2="; s2; "fixpoint="; (same = 0)
End

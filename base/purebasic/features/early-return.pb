EnableExplicit

Procedure.i FirstEven(Array nums.i(1))
  Protected i.i
  For i = 0 To ArraySize(nums())
    If nums(i) % 2 = 0
      ProcedureReturn nums(i)
    EndIf
  Next i
  ProcedureReturn -1
EndProcedure

Dim nums.i(3)
nums(0) = 3 : nums(1) = 7 : nums(2) = 8 : nums(3) = 10
Debug FirstEven(nums())

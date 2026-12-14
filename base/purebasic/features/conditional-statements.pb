EnableExplicit

Procedure RecordSign(n.i, List log.s())
  AddElement(log())
  If n > 0
    log() = "pos"
  ElseIf n = 0
    log() = "zero"
  Else
    log() = "neg"
  EndIf
EndProcedure

NewList log.s()
RecordSign(4, log())
RecordSign(0, log())
RecordSign(-2, log())

Type SecretCounter
Private:
    count As Integer = 0
Public:
    Declare Function nextValue() As Integer
End Type

Function SecretCounter.nextValue() As Integer
    This.count += 1
    Return This.count
End Function

Dim As SecretCounter counter
Print counter.nextValue(), counter.nextValue()

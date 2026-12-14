Function ClassifySign$(n%)
    If n% > 0 Then
        Return "positive"
    ElseIf n% < 0 Then
        Return "negative"
    Else
        Return "zero"
    EndIf
End Function

Print ClassifySign$(5)
Print ClassifySign$(0)
Print ClassifySign$(-3)

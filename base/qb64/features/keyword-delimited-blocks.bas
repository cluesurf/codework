Option _Explicit

Print ClassifySign$(5)
Print ClassifySign$(-3)
Print ClassifySign$(0)
End

Function ClassifySign$ (n As Long)
    If n > 0 Then
        ClassifySign$ = "positive"
    ElseIf n < 0 Then
        ClassifySign$ = "negative"
    Else
        ClassifySign$ = "zero"
    End If
End Function

Extern "C" Lib "c"
    Declare Function c_abs Alias "abs" (ByVal value As Long) As Long
End Extern

Print c_abs(-42), c_abs(17)

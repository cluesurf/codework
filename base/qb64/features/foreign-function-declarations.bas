Option _Explicit

Declare Library
    Function c_abs& Alias "abs" (ByVal value As Long)
End Declare

Print c_abs&(-42)
Print c_abs&(17)
End

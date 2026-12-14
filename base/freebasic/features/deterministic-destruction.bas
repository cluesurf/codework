Dim Shared As String dropLog = ""

Type ScopeGuard
    label As String
    Declare Constructor(ByVal guardName As String)
    Declare Destructor()
End Type

Constructor ScopeGuard(ByVal guardName As String)
    This.label = guardName
End Constructor

Destructor ScopeGuard()
    dropLog &= "drop:" & This.label & " "
End Destructor

Scope
    Dim As ScopeGuard outerGuard = ScopeGuard("outer")
    Scope
        Dim As ScopeGuard innerGuard = ScopeGuard("inner")
    End Scope
End Scope
Print dropLog

EnableExplicit

Define isReady.i = #True
Define hasError.i = #False

Debug Bool(isReady And Not hasError)
Debug Bool(Not isReady Or hasError)
; PureBasic uses non-zero integers as truthy in conditions.
Debug Bool(1 And isReady)

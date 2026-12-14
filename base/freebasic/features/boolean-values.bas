Dim As Boolean isReady = True
Dim As Boolean hasError = False
Dim As Boolean canRun = isReady AndAlso (Not hasError)
Dim As Boolean blocked = (Not isReady) OrElse hasError
Dim As Boolean fromInt = CBool(1)
Print canRun, blocked, fromInt

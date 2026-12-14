# Distinct boolean atoms T and F with strict logical primitives
Def isReady = ~T
Def hasError = ~F
Def canProceed = and o [isReady, not o hasError]
Def isBlocked = or o [not o isReady, hasError]

[canProceed, isBlocked] : <>
and : <1, T>

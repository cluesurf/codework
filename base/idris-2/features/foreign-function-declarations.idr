module ForeignFunctionDeclarations

%foreign "C:abs,libc"
prim__cAbs : Int32 -> Int32

cAbs : Int32 -> Int32
cAbs = prim__cAbs

fromNegative : Int32
fromNegative = cAbs (-42)

fromPositive : Int32
fromPositive = cAbs 17

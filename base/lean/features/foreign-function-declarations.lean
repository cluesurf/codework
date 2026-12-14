@[extern "abs"]
opaque cAbs (value : Int32) : Int32

def demoAbs : Int32 × Int32 :=
  (cAbs (-42), cAbs 17)

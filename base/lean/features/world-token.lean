-- `IO α` threads Lean's erased `Void IO.RealWorld` token sequentially through every effect.
def greetWorld (world0 : Void IO.RealWorld) : EST.Out IO.Error IO.RealWorld Unit :=
  IO.println "hello" world0

def main : IO Unit :=
  fun world0 => greetWorld world0

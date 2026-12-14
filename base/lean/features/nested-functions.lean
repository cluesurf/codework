def hypotenuse (width height : Float) : Float :=
  let square (value : Float) : Float := value * value
  Float.sqrt (square width + square height)

def tri34 : Float := hypotenuse 3.0 4.0
def tri512 : Float := hypotenuse 5.0 12.0

def circleArea (radius : Float) : Float :=
  3.141592653589793 * radius * radius

def sampleArea : Float := circleArea 2.5
def posInf : Float := 1.0 / 0.0
def notANumber : Float := 0.0 / 0.0

def infCheck : Bool := posInf.isInf
def nanCheck : Bool := notANumber.isNaN && (notANumber != notANumber)

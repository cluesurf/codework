namespace MathInternal
  def clamp (x lo hi : Int) : Int :=
    if x < lo then lo
    else if x > hi then hi
    else x
end MathInternal

namespace Prelude
  export MathInternal (clamp)
end Prelude

def highClamped : Int := Prelude.clamp 15 0 10
def lowClamped : Int := Prelude.clamp (-2) 0 10

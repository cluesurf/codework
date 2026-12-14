structure Complex where
  re : Float
  im : Float
  deriving Repr

instance : Add Complex where
  add a b := { re := a.re + b.re, im := a.im + b.im }

instance : Mul Complex where
  mul a b := {
    re := a.re * b.re - a.im * b.im
    im := a.re * b.im + a.im * b.re
  }

def Complex.magnitude (z : Complex) : Float :=
  Float.sqrt (z.re * z.re + z.im * z.im)

def first : Complex := { re := 3.0, im := 4.0 }
def second : Complex := { re := 1.0, im := -2.0 }
def sumComplex : Complex := first + second
def prodComplex : Complex := first * second
def firstMag : Float := first.magnitude

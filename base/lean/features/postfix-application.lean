-- User-defined postfix operator and stack-style postfix evaluation for `(a + b) * c`.
postfix:max "²" => fun (x : Int) => x * x

syntax "rpn[" term:max term:max "+" term:max "*" "]" : term
macro_rules
  | `(rpn[ $a $b + $c * ]) => `(($a + $b) * $c)

def computeScaled (a b c : Int) : Int :=
  rpn[ a b + c * ]

def firstResult : Int := computeScaled 3 4 5
def secondResult : Int := computeScaled 2 6 3
def squaredFive : Int := 5²

namespace Stats
  def minVal (a b : Int) : Int := if a <= b then a else b
  def maxVal (a b : Int) : Int := if a >= b then a else b
  def absVal (a : Int) : Int := if a < 0 then -a else a
end Stats

section
  open Stats (minVal maxVal)

  def lower : Int := minVal 3 7
  def upper : Int := maxVal 3 7
  -- `absVal (-3)` is unbound here because only `minVal` and `maxVal` were opened.
end

class Showable (α : Type) where
  showValue : α → String

instance : Showable Int where
  showValue n := toString n

instance : Showable Bool where
  showValue b := toString b

-- Compiled once using a runtime `Showable` witness dictionary passed implicitly.
def renderTwice [Showable α] (item : α) : String :=
  s!"{Showable.showValue item}, {Showable.showValue item}"

def renderedInt : String := renderTwice (7 : Int)
def renderedBool : String := renderTwice true

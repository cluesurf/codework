class Printable (α : Type) where
  render : α → String

instance : Printable Int where
  render n := toString n

instance : Printable Bool where
  render b := toString b

def formatPair [Printable α] [Printable β] (first : α) (second : β) : String :=
  s!"{Printable.render first}, {Printable.render second}"

def pairText : String :=
  formatPair (7 : Int) true

module TypeClasses

interface Printable a where
  render : a -> String

Printable Int where
  render = show

Printable Bool where
  render True = "true"
  render False = "false"

formatPair : (Printable a, Printable b) => a -> b -> String
formatPair left right = render left ++ ", " ++ render right

formatted : String
formatted = formatPair (the Int 7) True

-- The macro introduces an internal `temp` without colliding with a caller variable also named `temp`.
macro "swap! " a:ident ", " b:ident : doElem =>
  `(doElem| do
      let temp := $a
      $a:ident := $b
      $b:ident := temp)

def swapDemo : Nat × Nat := Id.run do
  let mut temp := 10
  let mut other := 25
  swap! temp, other
  return (temp, other)

theorem swappedCleanly : swapDemo = (25, 10) :=
  rfl

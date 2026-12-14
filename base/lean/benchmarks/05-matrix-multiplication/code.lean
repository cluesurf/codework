def multiplyMatrices (n : Nat) (a b : FloatArray) : FloatArray := Id.run do
  let count := n * n
  let mut c := FloatArray.mk (Array.replicate count 0.0)
  for i in [0 : n] do
    let iRow := i * n
    for k in [0 : n] do
      let aik := a.get! (iRow + k)
      let kRow := k * n
      for j in [0 : n] do
        let idx := iRow + j
        c := c.set! idx (c.get! idx + aik * b.get! (kRow + j))
  return c

def matrixStats (n : Nat) (c : FloatArray) : Float × Float × Float × Float × Float := Id.run do
  let count := n * n
  let mut trace : Float := 0.0
  for i in [0 : n] do
    trace := trace + c.get! (i * n + i)
  let mut sum : Float := 0.0
  for i in [0 : count] do
    sum := sum + c.get! i
  let mid := n / 2
  return (trace, sum, c.get! 0, c.get! (mid * n + mid), c.get! (count - 1))

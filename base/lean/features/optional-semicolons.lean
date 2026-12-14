def sumPair (a b : Int) : Int := Id.run do
  let left := a + 1
  let right := b + 1
  return left + right

def sumPairSemicolons (a b : Int) : Int := Id.run do
  let left := a + 1;
  let right := b + 1;
  return left + right

def firstSum : Int := sumPair 3 4
def zeroSum : Int := sumPair 0 0

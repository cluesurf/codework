def firstEven (nums : List Int) : Int := Id.run do
  for n in nums do
    if n % 2 == 0 then
      return n
  return -1

def foundEven : Int := firstEven [1, 3, 8, 10]
def missingEven : Int := firstEven [1, 3, 5]

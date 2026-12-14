def makeAdder (offset : Int) : Int → Int :=
  let captured := offset
  fun value => value + captured

def addSeven : Int → Int := makeAdder 7
def addTen : Int → Int := makeAdder 10

def twelve : Int := addSeven 5
def fifteen : Int := addTen 5

def sumHalf : Rat :=
  (1 : Rat) / 3 + (1 : Rat) / 6

def productThreeHalves : Rat :=
  ((2 : Rat) / 3) * ((9 : Rat) / 4)

#guard sumHalf == 1 / 2
#guard productThreeHalves == 3 / 2

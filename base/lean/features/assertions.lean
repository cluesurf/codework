def positiveRatio (numerator denominator : Int) : Int :=
  assert! denominator > 0
  numerator / denominator

def validRatio : Int :=
  positiveRatio 10 2

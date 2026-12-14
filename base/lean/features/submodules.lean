namespace Math
  def square (x : Int) : Int :=
    x * x

  namespace Test
    def runAssertions : Bool :=
      square 5 == 25 && square (-3) == 9
  end Test
end Math

def squaredFive : Int := Math.square 5
def testsPassed : Bool := Math.Test.runAssertions

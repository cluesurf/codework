namespace IntDescribe
  def describe (value : Int) : String := s!"int: {value}"
end IntDescribe

namespace TextDescribe
  def describe (value : String) : String := s!"text: {value}"
end TextDescribe

namespace PairDescribe
  def describe (first second : Int) : String := s!"pair: {first + second}"
end PairDescribe

open IntDescribe TextDescribe PairDescribe

def intResult : String := describe (42 : Int)
def textResult : String := describe "hi"
def pairResult : String := describe (3 : Int) (4 : Int)

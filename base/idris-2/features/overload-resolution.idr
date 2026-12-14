module OverloadResolution

namespace IntDescribe
  export
  describe : Int -> String
  describe value = "int: " ++ show value

namespace TextDescribe
  export
  describe : String -> String
  describe value = "text: " ++ value

namespace PairDescribe
  export
  describe : Int -> Int -> String
  describe first second = "pair: " ++ show (first + second)

intLabel : String
intLabel = describe (the Int 42)

textLabel : String
textLabel = describe "hi"

pairLabel : String
pairLabel = describe (the Int 3) 4

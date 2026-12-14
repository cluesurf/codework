pub fun int/describe(value : int) : string
  "int: " ++ value.show

pub fun string/describe(value : string) : string
  "text: " ++ value

pub fun pair/describe(first : int, second : int) : string
  "pair: " ++ (first + second).show

pub fun main()
  println(describe(42))
  println(describe("hi"))
  println(describe(3, 4))

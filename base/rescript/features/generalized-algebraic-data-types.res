type rec expr<_> =
  | IntLit(int): expr<int>
  | BoolLit(bool): expr<bool>
  | Add(expr<int>, expr<int>): expr<int>

let rec eval: type a. expr<a> => a = node =>
  switch node {
  | IntLit(n) => n
  | BoolLit(b) => b
  | Add(left, right) => eval(left) + eval(right)
  }

let sum: int = eval(Add(IntLit(2), IntLit(5)))
let flag: bool = eval(BoolLit(true))

assert(sum == 7)
assert(flag == true)
Console.log((sum, flag))

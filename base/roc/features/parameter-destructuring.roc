module [manhattan]

manhattan : { x : I64, y : I64 } -> I64
manhattan = |{ x, y }|
    Num.abs(x) + Num.abs(y)

expect manhattan({ x: -3, y: 4 }) == 7
expect manhattan({ x: 0, y: 5 }) == 5

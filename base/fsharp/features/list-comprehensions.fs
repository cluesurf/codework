let evenSquares =
    [ for x in 1..10 do
          if x % 2 = 0 then
              yield x * x ]

printfn "%A" evenSquares

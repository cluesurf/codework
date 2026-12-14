let evenSumPairs xs ys =
    [ for x in xs do
          for y in ys do
              if (x + y) % 2 = 0 then
                  yield (x, y) ]

printfn "%A" (evenSumPairs [ 1; 2; 3 ] [ 10; 20 ])

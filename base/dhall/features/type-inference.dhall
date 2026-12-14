-- Local bindings infer concrete static types directly from their initializers.
let numbers = [ 1, 2, 3 ]

let doubled =
      List/fold
        Natural
        numbers
        (List Natural)
        (\(n : Natural) -> \(acc : List Natural) -> [ n * 2 ] # acc)
        ([] : List Natural)

let total =
      List/fold
        Natural
        doubled
        Natural
        (\(n : Natural) -> \(acc : Natural) -> n + acc)
        0

let _ = assert : doubled === [ 2, 4, 6 ]

let _ = assert : total === 12

in  { doubled, total }

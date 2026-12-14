-- Natural values grow automatically with arbitrary precision and no overflow.
let pow2To100
    : Natural
    = Natural/fold 100 Natural (\(acc : Natural) -> acc * 2) 1

let factorial30
    : Natural
    = ( Natural/fold
          30
          { n : Natural, acc : Natural }
          ( \(state : { n : Natural, acc : Natural }) ->
              let next = state.n + 1
              in  { n = next, acc = state.acc * next }
          )
          { n = 0, acc = 1 }
      ).acc

let _ = assert : pow2To100 === 1267650600228229401496703205376

let _ = assert : factorial30 === 265252859812191058636308480000000

in  { pow2To100, factorial30 }

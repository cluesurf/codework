template PairOf(T: typedesc): typedesc =
  tuple[first: T, second: T]

let intPair: PairOf(int32) = (first: 4'i32, second: 9'i32)
let boolPair: PairOf(bool) = (first: true, second: false)

echo intPair.first + intPair.second
echo boolPair.first

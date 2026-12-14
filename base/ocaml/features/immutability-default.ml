let base = 10
let next = base + 5

let count =
  let counter = ref 0 in
  incr counter;
  incr counter;
  !counter

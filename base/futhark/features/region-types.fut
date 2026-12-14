-- Futhark infers lexical memory regions so temporary allocations are reclaimed
-- deterministically on scope exit without garbage collection or escapes.
type node = {value: i64, next: i64}

def sum_in_region : i64 =
  let total =
    (let nodes : [2]node =
       [ {value = 7, next = 1}
       , {value = 8, next = -1}
       ]
     in nodes[0].value + nodes[nodes[0].next].value)
  in total

entry main : i64 =
  sum_in_region

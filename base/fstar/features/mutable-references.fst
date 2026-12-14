module MutableReferences

open FStar.ST

let add_five (cell : ref int) : St unit =
  cell := !cell + 5

let compute_total () : St int =
  let total = alloc 10 in
  add_five total;
  !total

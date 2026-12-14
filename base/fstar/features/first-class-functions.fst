module FirstClassFunctions

open FStar.Mul
module L = FStar.List.Tot

let add_one (x : int) : int = x + 1
let square (x : int) : int = x * x

let apply_all (ops : list (int -> int)) (seed : int) : int =
  L.fold_left (fun acc step -> step acc) seed ops

let pipeline_result : int = apply_all [add_one; square] 3

let verify_first_class () : Lemma (pipeline_result == 16) = ()

module TypeInference

open FStar.Mul
module L = FStar.List.Tot

let doubled_sum =
  let items = [1; 2; 3] in
  let doubled = L.map (fun x -> x * 2) items in
  L.fold_left (fun acc x -> acc + x) 0 doubled

let verify_inferred () : Lemma (doubled_sum == 12) = ()

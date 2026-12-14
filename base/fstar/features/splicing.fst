module Splicing

open FStar.Tactics
module L = FStar.List.Tot
module R = FStar.Reflection

let splice_ints (prefix middle suffix : list int) : Tac unit =
  let flat = L.append prefix (L.append middle suffix) in
  let rec quote_ints (xs : list int) : Tac R.term =
    match xs with
    | [] -> `([] #int)
    | h :: t ->
        let h_tm = R.pack_ln (R.Tv_Const (R.C_Int h)) in
        let t_tm = quote_ints t in
        `((`#h_tm) :: (`#t_tm))
  in
  exact (quote_ints flat)

let middle : list int = [2; 3; 4]
let combined : list int = synth_by_tactic (fun () -> splice_ints [1] middle [5])
let without_middle : list int = synth_by_tactic (fun () -> splice_ints [1] [] [5])

let verify_splicing () : Lemma
  (combined == [1; 2; 3; 4; 5] /\ without_middle == [1; 5]) = ()

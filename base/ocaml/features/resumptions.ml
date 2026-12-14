(* Uses OCaml 5 Effect.Deep with multicont to resume a handler multiple times *)
open Effect
open Effect.Deep

type _ Effect.t += Flip : bool Effect.t

let choose_sum () =
  let first = if perform Flip then 10 else 1 in
  let second = if perform Flip then 10 else 1 in
  first + second

let all_choices thunk =
  match_with thunk ()
    {
      retc = (fun value -> [value]);
      exnc = raise;
      effc = (fun (type a) (eff : a Effect.t) ->
        match eff with
        | Flip -> Some (fun (k : (a, _) continuation) ->
            let multi = Multicont.Deep.promote k in
            Multicont.Deep.resume multi true @ Multicont.Deep.resume multi false)
        | _ -> None);
    }

let () =
  List.iter (Printf.printf "%d ") (all_choices choose_sum)
